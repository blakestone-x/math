# Stability and a finite matching inequality for two rich distances

Suppose $0<a<b$ are two lengths among $n$ distinct planar sites, each occurring on more than $n$ unordered pairs. Let $G$ be the union graph of these distance classes, let $m$ be its maximum matching size, and let $\tau$ be its minimum vertex cover size.

**Theorem.** If $m\ge4$ then
$$
                     n\le4m^2-\tfrac92m-2.                     \tag{1}
$$
For any sequence with $m=(1/2+o(1))\sqrt n$ and $n\to\infty$, put
$$
                     \Delta=4m(m-1)-n-2.
$$
Then $\tau=m+O(\Delta/m)=m+o(m)$ and
$$
                      b/a-1=O(\sqrt{\Delta}/m)=o(1).
$$
Moreover one may select one pin from each edge of **any** maximum matching so that all but $o(n)$ sites are unmatched and have precisely two pin neighbors, and all but $o(m^2)$ pairs of pins have the full eight distinct circle intersections as unmatched sites whose only neighbors among the pins are that pair. The circles at each pin have radii $a,b$; there are four assignments and two intersections per assignment. This describes incidence saturation, not a unique geometric shape.

The scale $m\sim\sqrt n/2$ is attained by [2125](../two-rich-distance-union-matching-2125/theorem.md); we do not need its construction for the proof. We do not claim sharpness of the lower-order term in (1).

## 1. Pin selection and exact slack

Fix any maximum matching, and write $U$ for the $n-2m$ unmatched sites. They are independent. For each edge choose as pin an endpoint with the greater number of neighbors in $U$, breaking ties arbitrarily. Write $V$ for the pins and $W$ for their partners. If both ends meet $U$, their neighbor sets there must be the same singleton; otherwise the matched edge could be replaced by two disjoint edges. Call a pin bad if it has at most one neighbor in $U$, and write $B$ for their number.

The partners of the nonbad pins have no neighbors in $U$ and are independent: if two such partners were adjacent, their two matched edges could be replaced by that edge and two edges from their pins to **distinct** sites of $U$, possible since each pin has at least two choices. Every bad partner has at most one neighbor in $U$. Thus
$$
          e(W)+e(W,U)\le (m-1)B+B=mB,\qquad
                          m\le\tau\le m+B.                     \tag{2}
$$
Here $e(W)$ counts internal edges and $e(W,U)$ cross edges. For the upper cover bound take $V$ and all partners of bad pins.

Write $d(X)$ for the number of neighbors of $X$ in $V$. For distinct pins $i,j$ write $c_{ij}$ for the number of their common neighbors **in $U$**. There are at most eight common neighbors in the whole set, by circle intersection. Set
$$
 D=\sum_{i<j}(8-c_{ij}),\qquad
 Q=\sum_{X\in U}\left(1+\binom{d(X)}2-d(X)\right).
$$
Both are nonnegative. In particular the exact cost in $Q$ at degree $d$ is $(d-1)(d-2)/2$, including cost one at degree zero. Double counting gives
$$
 \begin{aligned}
 e(V,U)&=n-2m+8\binom m2-D-Q,\\
 D&\ge\sum_{X\in V\cup W}\binom{d(X)}2,\\
 D&\ge7\left(\binom m2-\binom{m-B}2\right)
                  \ge \tfrac72 B(m-1).
 \end{aligned}                                                 \tag{3}
$$
Indeed every pair involving a bad pin has $c_{ij}\le1$. The last two inequalities are used separately, not added.

For integer $d\ge0$,
$$
      d/2\le1/2+\tfrac12\binom d2,\qquad
      d\le3/2+\tfrac12\binom d2 .
$$
Apply the first on $V$, the second on $W$. This gives
$e(V)+e(V,W)\le2m+D/2$. Combining (2)–(3) with at least $2n+2$ edges gives
$$
          \Delta\ge D/2+Q-mB\ge D/10+Q                         \tag{4}
$$
since $2m/[7(m-1)]\le2/5$ when $m\ge4$.

We show also $\Delta\ge m/2$. When $B=0$, keep the first degree inequality on $V$ and use $d\le1+\binom d2$ on $W$, giving
$e(V)+e(V,W)\le3m/2+D$. Substitution in (2)–(3) gives $\Delta\ge m/2+Q$. When $B=1$, $D\ge7(m-1)$, so $D/2-mB\ge m/2$. When $B\ge2$, $D/2-mB\ge(3m-7)B/4\ge m/2$ for $m\ge4$. This proves (1).

## 2. Incidence stability

In the stated regime $\Delta=o(m^2)$, so $D\le10\Delta$, $Q\le\Delta$, and $B\le 2D/[7(m-1)]$ by (3)–(4). This proves the cover conclusion.

Since $\binom d2\le3(1+\binom d2-d)$ for $d\ge3$, the contribution from sites of degree at least three to the pair-sum in $U$ is at most $3Q$. The number of sites in $U$ with exactly two neighbors in $V$ is therefore at least
$$
                  8\binom m2-D-3Q.
$$
It follows that at most $D+3Q$ pin pairs fail to have eight common neighbors of this exact kind: eight is the cap per pair and each such site is counted just once. Every full pair supplies both circle intersections for each of the four assignments. The two conclusions follow since $n\sim4m^2$ and $D+3Q=O(\Delta)$. In fact almost all these sites have no other neighbors at all, apart from their two pins, since $e(W,U)\le B$.

## 3. The two lengths must approach one another

Call a pair of pins full here if $c_{ij}=8$; we need not require degree two in this section. At most $D$ pin pairs are not full. Each full pair has pin separation in $(b-a,2a)$ by the strict triangle inequalities for two transverse intersections in the mixed assignment and in the equal-small assignment.

Choose a pin in at most $2D/m$ nonfull pairs, and take it together with its full partners. This gives $h\ge m-2D/m$ pins in a disk of radius $2a$. Eventually $h\ge m/2$ and $h\ge2$, so $\lambda=(b-a)/a$ belongs to $(0,2)$. Cover the disk by a square of side $4a$ partitioned into $k^2$ equal cells with $k=\lceil6/\lambda\rceil$, assigning boundary points uniquely. Cell diameter is at most $4\sqrt2 a/k<b-a$. All within-cell pairs are therefore nonfull. By the sum of squared occupancies,
$$
                 2D+h\ge h^2/k^2\ge h^2\lambda^2/64,
$$
where $k\le8/\lambda$. Thus $\lambda\le8\sqrt{2D+h}/h=O(\sqrt{\Delta}/m)$ by (1) and (4). $\square$
