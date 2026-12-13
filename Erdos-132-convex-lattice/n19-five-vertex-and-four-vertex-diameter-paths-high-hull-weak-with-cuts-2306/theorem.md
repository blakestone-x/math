# A five-vertex and a four-vertex diameter path with cuts: the weak gap

**Theorem.** Let nineteen distinct planar sites have at least eleven strict hull vertices. The diameter graph off its isolates is assumed to be a five-vertex path and a four-vertex path. Normalize the three largest distinct lengths to $D>1>d$, and suppose a unit pair between diameter isolates exists. Let $m$ be the minimum length. If
$$
                      m\ \ge\ w:=\sqrt{D^2-1/4}-\sqrt3/2 ,
$$
then at least two distinct positive lengths occur on at most nineteen unordered pairs each.

This includes equality and arbitrary positive cut counts. The proof forces a particular unit geometry and counts the possible third-length pairs in that geometry. It does not assume that all diameter isolates are nonvertices, and does not treat the no-cut case or the strict gap.

## 1. Saturation at the second length

Write $\mu$ for unordered multiplicity. There are seven diameters, so in a counterexample $\mu(1),\mu(d)\ge20$. In fact we will prove $\mu(1)\ge20$ forces $\mu(d)\le19$.

Let $A$ consist of the nine active sites, the diameter endpoints. All others are inactive. A cut is a unit pair between inactive sites; write $C$ for the cut endpoints, $c=|C|$. Among the remaining inactive sites let $E$ be those with a unit neighbor and $I$ those without, $i=|I|$. A **support** of an $E$ site is any unit neighbor, necessarily active. We call distances at least one high, and those below one low. A low distance exists: on the ten inactive sites no distance exceeds one and they cannot all be mutually equidistant in the plane. Every low distance is at most $d$.

Use the cyclic diameter and cut geometry of [1960](https://github.com/blakestone-x/math/blob/86b1e99d09af88319d8597798ea751ee094531b5/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §§1–2. Active sites and cut sites are strictly exposed by their respective diameter and unit disks. Every cut crosses all diameters and all disjoint unit pairs. The two diameter components give two jumps, each a pair of opposite gaps of the active polygon. Let $r=1,2$ count jumps occupied by cuts. There are at most $7-2r$ active unit pairs: three path switches (each joining the ends of a three-edge path), and two legs per unoccupied jump. This is the slot count with nine active sites, two components of multiple edges, and no repeated single steps since the components are paths. At most $4r$ unit pairs are arms from actives to cut sites, and at most $c-r$ are cuts.

Let $K$ be the intersection of the nine unit disks centered at active sites. It has interior by the midpoint of two inactive sites. By [2255](https://github.com/blakestone-x/math/blob/86b1e99d09af88319d8597798ea751ee094531b5/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) §2 all nine circles contribute positive arcs and no three can be tight together, as there is no intermediate mate in any diameter fan. The arcs occur in active order: reversing the outward normal strictly exposes the corresponding center among the actives, so the normal order gives their cyclic order. Thus a site of $E$ is a single with one support or a double at a junction of consecutive arcs. Each consecutive pair occurs at most once (each arc is connected, there are nine arcs and each transition is transverse).

The nine consecutive active gaps are the four sides of the two jumps and five **seams**, where the two ends share a diameter neighbor, the pivot. Indeed each single step in a path advances between two such ends. Seam ends have separation $l<1$. They are on the same open side of any cut, being both opposite the pivot, so they cannot be high. The geometric junction on that seam lies on the perpendicular bisector at distance
$$
                F(l)=\sqrt{D^2-l^2/4}-\sqrt{1-l^2/4}
$$
from the pivot, since the other choice is more than one from the pivot. By rationalization $F$ increases strictly with $l>0$. Hence $F(l)<w\le m$ and a seam junction cannot be a site. On either gap of an occupied jump a double is impossible: the two supports would be on opposite sides of a cut, yet both unit edges to the double must cross it. If $j$ is the number of doubles, $j\le4-2r$.

Counting all unit pairs gives
$$
        20\le(7-2r)+4r+c-r+(10-c-i)+j
                 \le21-r-i .
$$
Therefore $r=1,\ i=0,\ j=2$ and **every bound is attained**. There are five active marks, four arms, $c-1$ cuts, the two doubles on the unoccupied jump, and $8-c$ singles. In particular $2\le c\le8$.

## 2. The exact orders

Use $H$ for the strict polygon on $A\cup C$ only. Its order is
$$
                  1,2,3,4,5,\ [X],\ 6,7,8,9,\ [Y],
$$
where $X,Y$ are nonempty forward lists of cut endpoints. Here and below two consecutive digits name an unordered pair. The two active diagrams are

| additional diameter | common diameters | marks |
|---|---|---|
| $58$ | $16,26,27,37,48,59$ | $17,36,38,47,49$ |
| $49$ | $16,26,27,37,48,59$ | $17,36,38,47,58$ |

Indeed each diameter cell has one end on each active chain between cuts. The crossing diameters give coordinatewise order and every row and column occurs. Up to reversal put the longer component first and exchange rows so its alternating steps are row, column, row. The jump advances both indices, and the second component has the two possible orders of its single steps. This gives exactly the table, with the marks the three switch corners and both vacant legs.

The two doubles are $J_{34},J_{78}$, supported by the indicated pairs. The arms are
$$
          5Y_{\rm first},\quad 6Y_{\rm last},\quad
          9X_{\rm first},\quad 1X_{\rm last}.
$$
Cut cells on $X$ by $Y$ start first-first and end last-last. Every index occurs. The cells are coordinatewise ordered since disjoint cuts cross. Thus each step advances one or both indices by one. There are $c-1$ cells so every step advances just one: there are $c-2$ steps and the sum of advances is $c-2$. In particular **consecutive cut sites on a shore share a cut partner**. Every binary word of length $c-2$ is tried, including both singleton-shore possibilities. The arms apply even to a singleton, with both roles. All sides of $H$ are low by these incidences.

The four cross lengths of diameters $16,59$ are low. The squared-distance midpoint identity gives $2D^2\le4d^2$, so $D^2<1+d^2$. This ensures the acute scans used below.

## 3. Third-rank tests

Here we use the local ordered tests of [2210](https://github.com/blakestone-x/math/blob/86b1e99d09af88319d8597798ea751ee094531b5/Erdos-132-convex-lattice/two-diameter-stars-one-occupied-jump-2210/theorem.md) §§2–3, not its two-star theorem or any of its counts. We give their applicability in the present geometry, including the possibility that a single or a double is outside $H$.

### Exposure and the two flanks

Every vertex of $H$ is visible at scale one, meaning it lies on a unit circle whose closed disk contains every site. Use a cut partner for a cut vertex. Each active is an end of at least one seam, the seams being $12,23,67,45,89$. Its geometric seam junction is a witnessing center: put the two seam ends at $(\pm l/2,0)$, the pivot at $(0,h)$ and the junction at $(0,h_0)$ with $h=\sqrt{D^2-l^2/4}>h_0=\sqrt{1-l^2/4}$. Every inactive $T$ has height at most $h_0$ by the two end disks, so
$$
                  |T-J|<|T-\text{pivot}|\le1.                \tag{1}
$$
The active sites are within one of $J$ since $J\in K$.

At a pin in $H$ the high targets in $H$ form one consecutive block (checked in the verifier). At an $E$ pin the block in $H$ is its one or two consecutive supports. Any target in $H$ at distance $d$ must immediately flank that block. Use the acute scan of [1899](https://github.com/blakestone-x/math/blob/86b1e99d09af88319d8597798ea751ee094531b5/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md) starting at a diameter for an active pin, at a unit for any other pin. The condition for the unit start is $D^2<1+d^2$ as above, and visibility at one suffices also for a diameter start. A low intervening vertex of $H$ forces every later target in that acute sector to be strictly closer, hence below $d$.

For clarity about angular order, at a vertex of $H$ the scan uses its polygon angle. At an interior $E$ pin the order is cyclic. For an $E$ pin on or outside $H$, any side whose **closed exterior** contains the pin loses both ends as targets at distance at least $d$: both distances are strictly below that low side length. Here is the check.

* On a seam or between successive cut sites on a shore, use the common equidistant witness (pivot or shared cut partner) on the inner side. In a midpoint frame with side length $l$ the squared norm of an exterior point within one of this witness is at most $l^2/4$, since the witness has squared height at least $1-l^2/4$. The distances are strictly below $l$ for a point distinct from the endpoints.
* On $34,78$ use witnesses $7,8$ and $3,4$, respectively. On an active-to-cut side use the facing diameter mate at that jump and the corresponding cut partner. Explicitly for sides $5X_{\rm first}, X_{\rm last}6, 9Y_{\rm first},Y_{\rm last}1$ use respectively $(9,Y_{\rm first}),(Y_{\rm last},1),(5,X_{\rm first}),(X_{\rm last},6)$. These are two inner witnesses at distance at least one from their own ends and at most one from the opposite ends, each other and the pin. Thus local comparison (1) of [1963](https://github.com/blakestone-x/math/blob/86b1e99d09af88319d8597798ea751ee094531b5/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md) applies, which does not require a matching outside those four sites.

It follows that only the far chain remains for the scan. For an exterior point, the rays meeting the polygon lie in an angle below $\pi$ and their far intersections follow the sides whose open inner half-planes contain the point; tangent sides lose their ends too. For a point on a side use the inward semicircle. This justifies the flank test even when $H$ is not the whole hull. Test both ends for an $H$–$H$ pair.

### Unit lists

For each active $W$ let $P,N$ denote its predecessor and successor in $H$. The rays to the unit neighbors run from the $N$ ray toward the $P$ ray in the following order, omitting nonexistent entries:

1. the unit extension in $H$ just before the diameter mates;
2. a double with $P$;
3. singles supported at $W$, in order;
4. a double with $N$;
5. the unit extension in $H$ just after the mates.

The rays are inside the polygon angle by the closed-exterior comparisons on the incident sides. On the unit arc distance to $P$ decreases strictly and distance to $N$ increases strictly. A preceding active extension sees $P$ at $D$, while a preceding cut extension sees $P$ at one and every $E$ entry sees that cut neighbor below one. These incidences and their reversed versions are checked for every word. The two extensions themselves are ordered by the polygon. For the doubles use their unit incidence to $P$ or $N$ and the same strict monotonicities.

Given a proposed $d$ pair $Z,T$, take any such list containing $Z$ and erase the entries high to $T$. Now $Z$ must be first or last among the survivors. Indeed the disk of radius $d<1$ at $T$ clips the unit circle to a short arc if nonempty. If $T$ is the center itself there is no candidate. Otherwise surviving entries, all at distance at most $d$ from $T$, force every intermediate entry strictly inside that disk: the list spans less than $\pi$. With $T=P$ the entry must be **first** and with $T=N$ it must be **last**, by the monotonicities. Apply this to every list containing either end.

### A test only for two singles

Two singles can be at distance $d$ only if their supports are diameter mates. To prove this, write $S,T$ for the singles, supported at $W,V$ respectively, and suppose $WV$ is not a diameter, allowing $W=V$.

On each side of $S$ on the unit circle at $W$ we have a bounding position: the geometric junction for a seam, the actual double for a vacant gap, or the actual arm for a gap occupied by cuts. The position is selected by the corresponding incident side at $W$ in active order. For the actual positions the unit-list order just proved suffices. For geometric seam junctions one may work in the active polygon angle: every position of $K$ at unit distance from $W$ lies in this angle. Indeed use the same seam comparison for the adjacent active sides, and [1963](https://github.com/blakestone-x/math/blob/86b1e99d09af88319d8597798ea751ee094531b5/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md) comparison (1) on each ordinary active side with opposite diameter partners (also on $56,91$ using $9,1$ and $5,6$ respectively). All the witnesses are active, hence within one of every point of $K$. On the incident seam the geometric junction sees the neighboring center at one while $S$ sees it below one, placing them strictly in the required order. The active angle lies inside the $H$ angle, so these orders agree.

The two actual types of bound are inactive sites at distance at most $d$ from $T$, since $T$ is not a cut site. For a geometric seam bound use (1): its pivot is a diameter mate of $W$, thus is not $V$. The pivot is therefore at distance at most $d$ from $T$. Both bounds are within $d$ of $T$, and their intervening unit-arc point $S$ is strictly closer. This proves the test. We impose **no** analogous requirement on pairs involving a double.

## 4. Complete finite count

For fixed $c$ and either orientation, take each of the $2^{c-2}$ cut words and all $\binom{16-c}{8}$ weak compositions of $8-c$ singles over nine supports. During enumeration the singles at one support are individually labeled by their order in its unit list; no other list contains them. This retains every single, including middle entries. For each resulting configuration of labels [verify.py](verify.py) examines all $\binom{19}{2}$ pairs, excluding high pairs, applying the flank and single tests where appropriate, and applying all unit-list erasures. All tests are necessary, not assumptions of simultaneous realizability. No lower length is assigned coordinates.

| $c$ | rows per orientation | maximum candidates, diameter $58$ | maximum candidates, diameter $49$ |
|---:|---:|---:|---:|
|2|3003|19|19|
|3|2574|18|18|
|4|1980|18|18|
|5|1320|18|18|
|6|720|17|18|
|7|288|17|17|
|8|64|16|16|

Run **python3 -IB verify.py** with assertions and compare [replay.txt](replay.txt). Across all 19,898 rows fewer than twenty pairs can have length $d$. This proves the theorem. $\square$

The check uses only finite combinatorics, not numerical fitting, external peer review or formal proof-assistant verification.
