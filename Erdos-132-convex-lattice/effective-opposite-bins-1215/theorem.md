# Opposite normal bins and a shorter single-band cutoff for Erdős–Pach #132

**Theorem.** A set of $n\ge10^{7650}$ distinct planar points determines at least two positive distances occurring on at most $n$ unordered pairs.

This is a classical sharpening of [the single-band argument, batch 1201](../effective-single-band-1201/theorem.md). It uses the companion [sharper circle and sparse-anchor bounds](../effective-anchor104-1213/theorem.md) and the indicated results in [Dwij Mehta's Lean work](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/README.md). It does not constitute a Lean verification of the new theorem or resolve the smaller finite range.

## 1. Setup and the lower bound

Suppose the conclusion fails for $A$, so the Hopf–Pannwitz diameter theorem implies that every other positive length is rich (occurs on more than $n$ unordered pairs). Use $J=10000$ and let $\Lambda$ consist of the largest $J$ distinct distances. They exist by the elementary two-anchor bound $n\le2t^2+2$ for $t$ distances. Write $D$ for the diameter and $B_j$ for the union of the first $j$ extreme-vertex peeling layers.

The companion circle and sparse-anchor bounds apply throughout with $K=1$ and $b=1$: all required reciprocal densities are at most $10^{71}$, and
$$
\max(128,2^{64}(10^{71})^8,2^{864}(10^{71})^{104})<10^{7650}
$$
since $2^{864}<10^{261}$. In particular each circle contains fewer than $n/(10J^2)$ points. All lengths in $\Lambda$ are at least $D/2$: otherwise each point has distance at least $D/2$ from one of two fixed diameter endpoints, putting $A$ in at most $2J$ such circles, impossible.

By [the layer lemma](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Layers.lean#L142-L144) both endpoints of every top-$j$ distance lie in $B_j$. The diameter and second-largest length thus both occur with full multiplicity in $B_2$. [Vesztergombi's second-distance theorem](https://doi.org/10.1016/0012-365X(87)90027-6) bounds that multiplicity by $3|B_2|/2$, so $|B_2|>2n/3$. Both classical bounds are recalled in [Morić and Pritchard, introduction](https://arxiv.org/pdf/1103.0412#page=1).

Let $T$ be all endpoints of minimum-distance pairs. The angle between two minimum-distance edges from one point is at least $60^\circ$, so degrees are at most six and $|T|>n/3$. Put $h=1/(10000J)$. By [chain selection](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/ChainSelect.lean#L68-L70), $T\cap B_J$ contains a chain of $m$ marked points with $|T\cap B_J|\le6Jm+2J$. The common anchor length is the minimum distance, and no subchain of total length at most that distance contains more than two points. Apply the companion sparse-anchor bound with $B=2$, $q=12J/h$; it gives $m<n/q$, so $|T\cap B_J|<hn$ since $2J\le hn/2$. Consequently
$$
n-|B_J|>(1/3-h)n,\qquad
|B_J\setminus B_2|<hn,\qquad
|B_2|<(2/3+h)n .
$$

Each rich top-$J$ graph on $B_J$ has more than $n$ edges. Peeling vertices of degree at most one cannot decrease edges minus vertices, so its 2-core has more than $n-|B_J|$ edges. Its [maximum degree is below $8J$](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/CoreDegree.lean#L125-L127), so restriction to $B_2$ leaves more than $(1/3-h-8Jh)n$ edges. Summing, the number $E$ of unordered pairs inside $B_2$ at lengths in $\Lambda$ satisfies
$$
E>(J-1)(1/3-h-8Jh)n>3320n. \tag{1}
$$

## 2. Interior edges force exactly opposite frames

In each of the first two layers, choose one strictly inward supporting unit normal at each vertex of that layer: every other point of the layer projects strictly positively onto it relative to the vertex. Such a direction exists by strict separation from the convex hull of the other vertices. Assign each chosen normal to its nearest one of 36 equally spaced unit vectors (ties assigned once). Write $\theta=\pi/36$, $a=\tan\theta<1/10$, the latter following from $\pi<22/7$, $\sin\theta\le\theta$ and $\cos\theta\ge1-\theta^2/2$.

Form one arc per nonempty bin per layer. Its coordinates $(U,V)$ have positive $V$ along the bin center and $(U,V)$ positively oriented. For two points, strict support at both endpoints gives $|\Delta V|\le a|\Delta U|$. Indeed each normal has horizontal-to-vertical component ratio in $[-a,a]$, so the two inequalities bound the secant slope and rule out coincident $U$. For any ordered three points, the line supporting the middle one lies strictly below the other two; hence the middle point is strictly below their chord. Thus these are [Mehta arcs](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxBasic.lean#L166-L176), without imposing any width subdivision. Their strict convex position follows from the same supporting lines.

Mark as boundary the first and last $J$ points of each arc in increasing $U$, including the whole arc if shorter. Consider a pair $p,q$ at length $d\in\Lambda$ with $p$ interior to its arc. In that arc's frame write $q-p=(u,v)$. We claim
$$
|u|<a|v|,\qquad v>0. \tag{2}
$$

If $|u|\ge a|v|$, orient the horizontal coordinate so $u\le0$. Along the arc to the right of $p$ distances to $q$ strictly increase. In fact for a position $p+(t,b)$ there, $t\ge0$, $|b|\le at$, and any forward increment $(w,z)$ has $w>0$, $|z|\le aw$. The dot product of $(t-u,b-v)$ with this increment is at least $w((1-a^2)t+|u|-a|v|)\ge0$. The squared norm thus strictly increases. This gives $J$ distinct distances greater than $d$, impossible.

Hence $|v|>0.99d\ge0.495D$. If $v<0$, the entire arc is above $q$ since its vertical span is at most $aD$. For every ordered triple the middle point lies strictly below the chord and above $q$ in vertical coordinate. Its distance to $q$ is therefore strictly less than the larger endpoint distance, by comparing vertically to the chord and using convexity of the norm. It follows that one side from $p$ has strictly increasing distances away from $p$: if any point to the left has distance at most $d$, the triple inequality forces all points to the right to be farther than $d$ and strictly increasing; otherwise all left points are farther and increase going left. Again this gives $J$ larger distances. This proves (2).

By (2), the angle between $q-p$ and the bin center at $p$ is strictly below $\arctan a=\theta$. If both ends are interior, apply this at $q$ to $p-q$ as well. In circular angular distance (so also across the $0/2\pi$ seam), the triangle inequality shows that the two inward bin centers differ by strictly less than $2\theta$ after one is reversed. This strictness holds even for a vertex assigned by a tie, since the growth argument excluded equality in (2). But the reversed vector is also a bin center and the spacing equals $2\theta$. The centers are thus **exactly opposite**. Moreover the two entire arcs $X,Y$ satisfy the separation condition of Mehta: for any $x\in X,y\in Y$ the vertical projection from $x$ towards $y$ in the first frame exceeds $0.495D-2aD>0.1D$, which exceeds or bounds one tenth the absolute horizontal projection. The same holds in the other frame by reversal.

There are at most 72 arcs, and each has at most two partner arcs, one per layer in its opposite bin. Thus there are at most 72 unordered arc pairs with an interior edge. Their total size sum $\sum (|X|+|Y|)$ is at most $2|B_2|$. Boundary edges contribute fewer than $144J\cdot Jn/(10J^2)\le15n$ by the circle bound (or zero if there are none).

## 3. Count the occupied cells

For each such unordered arc pair choose an order $X,Y$, and count all its edges at lengths in $\Lambda$, not just interior ones. Partition each arc into consecutive blocks of $2J$ sites (possibly a shorter final block). A cell is a pair of blocks. Use [Mehta's occupied-cell bound](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxPair.lean#L197-L229), which applies to **any subset** of the occupied cells by the same no-cross property: at most twice the number of used rows plus twice the number of used columns. It requires the arcs and separation proved above, not the short-width hypothesis used elsewhere to produce separation. The total number of occupied cells across these pairs is at most
$$
2|B_2|/J+288 .
$$

A bad cell contains a complete $3$-by-$5$ set of edges, three sites on the $X$ side. Otherwise pad the two blocks by isolated vertices to $2J$ each and let $d_i$ be degrees on the $Y$ side. Each triple on the $X$ side has at most four common neighbors, so
$$
\sum_i (d_i-2)_+^3\le6\sum_i\binom{d_i}{3}
\le24\binom{2J}{3}\le4(2J)^3.
$$
By Hölder, the good cell has at most $4J+(4(2J)^5)^{1/3}\le2400J$ edges, since $128J^2\le2396^3$. Their total is at most
$$
2400J(2|B_2|/J+288)<3210n.
$$

For a bad cell, [Mehta's configuration argument](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxPair.lean#L67-L92) pins a length in each block to a list of at most $42J^{15}$ possibilities per side. The five sites have no collinear triple by strict convex position. For each side and each fixed positive length on its list, the number of blocks containing a pair at that length is below $n/10^{71}$: use [the anchor-block proof](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxBad.lean#L20-L119) with the companion sparse-anchor bound, $B=1$, $q=10^{71}$. Explicitly, take the earlier point from one such pair per block. They form a chain in the arc order; the next chosen point lies beyond the partner, at strictly greater distance than the anchor length by the small secant slopes. Thus even two consecutive chosen points traverse more than the anchor length.

By the occupied-cell bound on the bad subset, each arc pair has at most $4\cdot42J^{15} n/10^{71}$ bad cells. Each costs at most $4J^2$ edges, so all bad cells together contribute at most
$$
72\cdot16\cdot42J^{17} n/10^{71}<49n .
$$
Adding the boundary and good-cell estimates yields $E<(15+3210+49)n$, contradicting (1).

Run **python3 verify.py** to check the integer and rational margins; this does not verify the underlying geometry or formalize the proof.

