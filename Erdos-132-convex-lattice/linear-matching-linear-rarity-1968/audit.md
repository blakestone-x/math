# Independent review of the linear matching-rarity transfer (1968)

**Final PASS**, both clauses as written, on theorem.md **156c9aca736d805395c239a778dfa8684fd697ce822d64b08d77a5a43c6f6b36**, verify.py **08200119f34749f48d1ed6402109a206d1dc88b3426c6a54fed4c28632b2e4c8**, replay.txt **28d9a8ae153487839835afe9b418c1f5245bd488deeaf7950b3d9f1d41da27e6**. The cold replay matched. This is internal mathematical review, not external peer review or formal verification.

## 1. Populations and the no-cut block

The matching budget (1964) indeed applies even with unsupported sites and gives $a+i\le5\nu-1$ under the stated strict richness. In the no-cut case every assignment is to an active support, and every pair in $F$ has length strictly below one. At an active pivot $P$, with a diameter mate $Q$, the inequality $2(Q-P)\cdot(Y-P)\ge|Y-P|^2>0$ gives the open angular semicircle for all other sites. The singleton block follows from this semicircle and the circle chord formula.

In a nonsingleton independent contiguous block $H$, each active site is within one of every other member of that block. Any point of its hull not itself a member is strictly within one of every member, by strict convexity of each squared distance along a nontrivial convex combination of distinct points. This excludes the closed segment between its extreme vertices as well as the active hull portion on the block side. A point on the extended line beyond the segment would contradict an endpoint's strict extremality on the full set.

For an exterior assigned point on the block side, the active sites all remain strictly exposed upon adjoining it. So it is on the arc between the block endpoints on that side, in the enlarged strictly convex polygon. A segment to its assigned support has a block subarc whose interior contains neither block endpoint. Choose a block endpoint different from the support, and any diameter edge out of that endpoint. Its other end is outside the independent block. These are four distinct sites and the two edges do not cross. The two diagonals must have sum strictly greater than $D+1$, yet the one incident to the assigned point is at most one and the other at most $D$. The contradiction holds also for the two-vertex block and when one endpoint is the support. Hence all assigned sites are strictly on the complementary side.

Adjoining the whole assigned class at once to $H$ is legitimate: each support disk contains both the class and $H$, exposing its assigned point by strict convexity; every active vertex has an exposing diameter disk. The assigned sites consequently form one contiguous arc. For a triple $U,V,Z$ on that arc, the assigned support of $U$ falls on the other arc, in either traversal. With the proof's translated vectors, positivity of the two cone coefficients follows from this strict cyclic order. The directions of $v,z$ are acute to $p$ by the disk at $T_U$. Under the reversed distance inequality the projection perpendicular to $p$ gives $\gamma<1$; strict exposure excludes $\alpha+\gamma\le1$. The disk at $T_Z$ gives
\[
  2w'\cdot p\ge |w'|^2,\quad
  2w'\cdot(p-z)\ge1-|z|^2>0,\quad
  2w'\cdot(v-z)\ge |v|^2-|z|^2\ge0.
\]
In particular the first comparison does not require distinct assigned supports. Combining them with $\alpha>1-\gamma>0$ gives exactly the claimed contradiction. This proves monotonicity without presupposing that the assigned class lies on the original full hull.

## 2. Chain sizes and the numerical test

The open-cut construction in 1953 §§3–4 supplies the chain of size $\lceil b/2\rceil$ before imposing any small-surplus condition: a cut-degree-one endpoint plus its larger open side. For a no-cut forest, a simultaneous jump is necessary by the diameter edge count in the absence of such a jump. Starting just after it splits the active list into the disjoint coordinate intervals of 1964, each independent. These handle shared endpoints within the forest. In the general no-cut alternative the weight sum over matching edges is at most $b$, since assignments are single and the endpoints disjoint. For the lightest edge, a diameter wholly inside one open arc would be disjoint and noncrossing, which is impossible. No assigned points to the discarded pair are restored in this estimate.

For $R\le n/256$ the global rank bound is strict because $\binom n2/(n+1)<n/2$. Using the $+1$ of (1) gives the following lower slacks for $57u-56L-150$, at the minimum $n$ in the two ranges:
\[
 \begin{array}{c|c|c}
 \eta & n_{\min} & \text{lower slack}\\\hline
 0&2048&312\\
 1/256&524288&104973/2
 \end{array}
\]
Both affine slopes are positive. This is precisely the 1953 angular test with **global** $L$, not only the chain distance count. On the resulting circle, from a circle site at least $(n-2)/2$ positive distances arise to other circle sites. For each, the graph on the circle has degree at most two; only one length may gain extra edges from a center. Thus even $(n-2)/2-1$ rare lengths exceed $n/256$ in the indicated ranges.

## 3. Small matchings and the rank indexing

For a pin in $B$ looking at a support group, the pin is not the group's active center. Both its ray and all group rays are in the same open semicircle. From a target strictly beyond the first and last $j$ positions there are at least $j$ further group sites on the side away from the pin's ray, giving strictly larger lengths by the cosine law; no such site can be the pin. If rays agree either direction suffices. Every one of those lengths is strictly below one by the no-cut hypothesis. This would contradict the use of the $j$-th largest **subunit** rank. Thus both endpoints of each pair inside $B$ are among at most $2ja$ candidates. Two intersections per group per candidate, dividing by two, gives $2ja^2$. For a remaining pin coinciding with an active center the radius mismatch $d<1$ leaves no group contact there; otherwise the two-intersection bound holds. Adding the $w$-site terms indeed gives at most $5jw^2$.

A largest group contributes at least $b/a-1$ different subunit lengths by pinning the first ray. Since $a\le w$ and $w\le5\nu-1$, one has $b/a-1\ge n/w-2\ge n/(5w^2)$ at $n\ge2048\nu$. Thus the indicated number of ranks exists even if the quotient is integral; adding the diameter gives the **strict** lower bound after the floor. Finally $5\cdot1274^2=8\,115\,380<8\,388\,608=2^{23}$. No small-matching claim at rate $1/256$ is needed for the frozen proof.

## Independent checks

Run **python3 -IB independent.py** and compare **independent.out**. The diagnostic uses rational antipodal configurations and small exact unit-support arcs to check the block and rank conclusions independently of the submitted combinatorial code. It tests 1,638 blocks via their longest extensions, 9,804,704 triple comparisons, 79,625 pair-rank tests and the scalar margins. The examples test the intermediate geometric statements and need not satisfy the richness hypothesis. The continuous claims rely on the argument, not these finite tests.
