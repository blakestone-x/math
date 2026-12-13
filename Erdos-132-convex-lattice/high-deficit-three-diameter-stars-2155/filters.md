# Proof of the incidence bounds and certificate specification

Use [the theorem's notation](theorem.md), in particular the four unselected masks F, F-, H, K with no intermediate leaf. A **high** pair has length $D$ or one. We count $d$-pairs in $\mathcal H\cup E$, but the hypotheses always refer to all of $S$.

## 1. Polygon and flank comparisons

All sides of $\mathcal H$ are at most $d$. In the six-block order a leg skips a block, a diameter skips two, and active-to-cut contacts or actual cuts are also nonadjacent. This remains true inside a fan, whose two leaves are not unit neighbors.

In an occupation the four cross distances between $XL$ and $YM$ are all at most $d$ (sides of the active order and absent legs). Their squared sum is at least $2D^2$ by the midpoint identity. Hence $D^2\le2d^2$ when $q>0$. With no occupation use $PU$ and the first facing diameter of the next block ($Aa$ in F and F-, $RV$ in H and K). Among the four cross lengths at most one can be unit, since $P$ is the **wrong** end of the leaf block for this jump. Thus $2D^2\le1+3d^2$. In all cases
\[
                       D^2<1+d^2,\qquad d^2>D^2/3.                \tag{3}
\]

We give the local details of the scan used in [2131, cuts §§1–2](../two-component-induced-two-diameter-rarity-2131/cuts.md); no two-component result is used. If an $E$ site is on the closed outer side of a side of $\mathcal H$, it is strictly closer to both ends than their separation:

* For two mates of one pivot or consecutive cuts with a common cut partner use that common witness, at equal distances at least one on the inner side. With ends $(0,0),(l,0)$ and witness $(l/2,h)$, $h>0$, the site $(x,y)$ with $y\le0$ lies within one of the witness, whence $x^2+y^2\le lx$. Since the ends are distinct from this site both distances are strictly less than $l$.
* Otherwise use two inner witnesses. At a vacancy use the facing mates; on an active-to-cut side use the facing mate and the first or last opposite cut site respectively; on consecutive cut sites with a simultaneous step use their two opposite cut partners at that step. They are distinct, each at least one from its own end and within one of the opposite end, the other witness and the $E$ site. These assertions follow from the list order and (1), allowing missing contacts. Apply [1963, elementary comparison (1)](../matching-junction-locality-1963/theorem.md), which requires just these inequalities, not the matching hypotheses of its main theorem.

For a pin in $\mathcal H$ the high polygon targets are a consecutive block: diameter mates extended by any unit arms, or a cut interval extended by any active contacts. At an $E$ pin they are its one or two supports; the latter straddle a vacancy. Any polygon target at $d$ must flank this block **immediately**. Indeed use the [acute scan of 1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) from a mate at an active pin (scale $D$), or from a unit contact at a cut or $E$ pin (scale one). Every polygon target has an enclosing disk through it of radius at most one. Use the opposite partner at cut sites; at active sites use [2101, geometry §1](../high-deficit-forest-induced-budget-2101/geometry.md), the common witness at two leaves or the unit step toward a leaf mate, covering all inactive sites too. There are no suppressed leaves in these four masks.

By (3) the $d$ ray is acute to the starting ray. On its side of that ray a visible intervening vertex of distance at most $d$ would force it strictly shorter, by the cited scan. The ray order agrees with cyclic order at an interior pin or with the inside-angle order at a polygon vertex. At an exterior $E$ pin every polygon target at least $d$ lies on the far chain by the closed-outer-side tests above: end vertices on the visible near chain, including any tangent side, are strictly closer than $d$. The far chain is ordered by rays in a sector of width at most $\pi$. At a pin on a side use the inner semicircle. Thus passage from the starting ray to the $d$ ray justifies the flank test also for $E$.

### Paid internal pairs

Call pairs across the two opposing closed lists $X,Z_1,\ldots,Z_s,Y$ and $L,T_1,\ldots,T_r,M$ internal to their jump (use empty cut lists in a vacancy). Reserve every missing leg of a **vacancy** and missing contact (1) for the finite pool. All other internal $d$-pairs together number at most $c-q$. Indeed, a vacancy has no more possibilities. For an occupation with $g$ cut components and $s_0$ of them on two sites, the immediate-flank argument of [2000, §4, (8)](../high-deficit-pure-matching-cuts-2000/theorem.md) works locally as follows:

* A subunit cut cell at $d$ must immediately flank both its row and column intervals. For example just before its row and just after its column requires the adjacent occupied cells one place to the right and one place above. By monotonicity these are the two neighbors of a turn, or the two cells of a simultaneous step. A component of $m$ sites has $m-2$ steps, hence at most $\max(0,m-3)$ turns. The cut-pair total is at most $s+r-3g+s_0+2(g-1)$.
* At the first end only $XT_2,LZ_2$ can be additional active-to-cut pairs. The former requires $XT_1=Z_1T_2=1$ (both flank tests), the latter the other first step. At most one is possible, none if the first component has size two, and likewise at the last end. If $s_L,s_R$ indicate size two for the first and last components then $s_0-s_L-s_R\le g-1$, so the bound so far is $s+r-1$.
* An active leg $XM$ at $d$ requires $XT_1=MZ_s=1$ and both lists singleton by both flank tests; likewise for $YL$. With two singleton lists the preceding count is zero, leaving one credit. Both legs would require all four contacts. This is impossible by the local short-jump lens comparison [2131, cuts §1](../two-component-induced-two-diameter-rarity-2131/cuts.md): here $XL=YM=D$, $XM,YL\le d$, $XY,LM\le1$, the cut is unit and $D^2+d^2\le2$. Equivalently, at the midpoint $O$ of $XY$ put $r_0=OT_1=\sqrt{1-XY^2/4}$. Then $OL,OM\le r_0$ by squared distances. The unit lens at $L,M$ contains the disk at $O$ of radius $1-r_0$, whose farthest point from $T_1$ is at distance one. The projection of $T_1$ is strictly inside $LM$ by the above comparison (1) of 1963 with witnesses $X,Y$, so the unique farthest point of the lens is its opposite corner $Z_1$ (the smooth farthest point of either circle lies outside the other disk). As $Z_1T_1=1$, this forces $OZ_1=1-r_0$ and hence equality through $O$ to both $L$ and $M$, impossible for distinct $L,M$.

This proves the internal bound and justifies omitting the two-singleton masks with all four contacts.

## 2. Singles and ordered unit lists

For a single $J$ supported at $R$ and any mate $S$ of $R$, the other high polygon neighbors of $S$ must all lie strictly on the same side of $RS$. In fact $J$ must be on that side too. This is the sign test of [2131, §2](../two-component-induced-two-diameter-rarity-2131/theorem.md): use $R=(0,0),S=(D,0)$. For a second mate $L$ at $S$,
$2J\cdot L\ge |L|^2=2S\cdot L>0$, and $J_x\le1<D$ forces $J_yL_y>0$. For a unit neighbor $K$ write $J=(\cos u,\sin u)$, $K=(D-\cos v,\sin v)$. Both angles may be taken in $(-\pi/2,\pi/2)$ by $JS\le1$, $RK\le D$. Weakly opposite signs imply
\[
 JK^2=D^2+2+2\cos(u+v)-2D(\cos u+\cos v)
      \ge(2-D)^2=1-p+2(D-1)^2>d^2
\]
by $1-\cos(u+v)\le (1-\cos u)+(1-\cos v)$. But $JK\le d$ by the single support and absence of cuts at $J$. The checker keeps every support passing this necessary test. In F the only such site is $U$: at each simple opposite endpoint the two unit contacts bracket the mate, while the leaves are barred by their sibling and the opposite arm at $U$.

At each active $w$ order **actual** unit neighbors by the inner polygon angle from the next polygon ray to the previous one. Polygon units are inside this angle; the closed-outer-side tests give the same conclusion for the $E$ neighbors. The order is
\[
 \begin{array}{c}
 \text{polygon arm just before the mate block},\\
 \text{junction with the preceding polygon site},\\
 \text{singles in their angular order},\\
 \text{junction with the following polygon site},\\
 \text{polygon arm just after the mate block},
 \end{array}                                                      \tag{4}
\]
omitting absent entries. To see the first comparison, a preceding arm has maximal distance to the preceding polygon site $R$: it is the mate of $R$ at a vacancy or the last cut opposite $R$ in an occupation, so their distance is $D$ or one respectively. Every $E$ point on this unit circle is strictly closer to $R$ (in the latter case $R$ is a cut site). On an arc of angle less than $\pi$, distance to $R$ increases toward the start of the list. Among $E$ sites the junction supported by $R$ is at distance one from $R$, unlike any others on the list. Reverse for the other end. The bracketing uses actual sites, not merely feasible or virtual junctions.

For a proposed $d$-pair $xy$ apply this rule on **each** list containing $x$. Remove from the list all entries at distance at least one from $y$ (do not remove $y$ itself if present). Then $x$ must be an extreme: the disk at $y$ of radius $d<1$ intersects the unit circle at $w$ in at most a short arc, and an intermediate point on the ordered arc between two retained entries is strictly closer than $d$. If $y$ is the next polygon neighbor of $w$, only the last extreme can work by angular monotonicity, and for the previous neighbor only the first. Repeat at $y$. Removing still more entries, other than the tested one, can only weaken the test.

Consequently an interior single among three or more at the same support has **no** $d$-neighbor: its two bracketing singles are within $d$ of every site other than their common support, including the case that one of them is the proposed neighbor. For pair counts keep just the first and last singles and every junction, $e'$ sites. The test also applies to a possible unsupported point $O$ as a target: no entries are erased because $O$ has no high neighbor.

Finally at most two points of $E$ can be at $d$ from any one point of $E$. Such targets lie on an arc of angle at most $\pi/3$ (all mutual distances at most $d$). For a middle target $Z$, an active unit support $w$ sees the two extremes at most one away. Since $wZ=1$ is at least both extreme distances, as in §3 below, the direction opposite $w$ must lie between the extreme rays; all three distances to $w$ are then greater than $d$. Each must equal one, impossible by distinct-circle intersection (the pin and $w$ differ). This gives the claimed degree bound without any hypothesis on $q$.

## 3. The middle test for occupied profiles

For $q>0$, $D^2\le2d^2$. Any subset of at least three $d$-neighbors of any pin lies in an arc of angle at most $\pi/2$: all pairwise angular distances are at most $\pi/2$, and unwrapping about one member gives the assertion. Suppose $Z$ is strictly between extremes $L,R$ on such an arc, and $w$ is not the pin. If
\[
                     wZ\ \ge\ \max(wL,wR),
\]
then the direction opposite $w$ from the pin belongs to the arc: otherwise the distance maximum would occur strictly away from the interior at an endpoint. Thus **all** listed neighbors on the arc are farther than $d$ from $w$, by the cosine law with angle at least $\pi/2$ and nonzero pin-to-$w$ distance. In particular:

* If $Z$ has an inactive unit partner $w$ this is impossible, since three common points on the $d$-circle and unit circle are impossible. This excludes cut sites and active sites with inactive unit partners from the middle.
* If $w$ is a diameter mate of $Z$, it must see both extremes (indeed the entire list) at a high distance.
* If $w$ is an active unit partner of $Z$, it must see at least one extreme at $D$; otherwise all three distances from $w$ would again be one.

None of these witnesses is the pin, since its distance to $Z$ is $d$. These tests apply to arbitrary subsets, not only to complete neighborhoods.

## 4. Finite exhaustion

Run from this directory with Python 3.8 or later:

    python3 -IB verify.py | cmp - replay.txt

The code is part of the proof. It uses no floating point. The following explains why the finite objects contain every relevant configuration.

1. Enumerate which of the three jumps are occupied. At a vacancy J or j specifies the junction in the first or second gap. A one-loss vacancy can lack its junction (X) or one of its two legs (suffix L or R). At an occupation, enumerate all contacts and connected staircase (all), the same plus one simultaneous step (skip), or a single missing contact (L,R in the first gap; l,r in the second, always first or last respectively). Retain one loss in F- and zero elsewhere. A simultaneous step requires both lists nonsingleton. By §1, singleton opposite lists with all contacts are impossible.
2. Only first and last cut participants are stored, coincident for a singleton list. The **external** polygon flanks are exact as candidates under this compression. At an active pin the block contains at most the very first or last cut at either end. Any flank further into that cut list remains internal. At a cut pin an external flank can occur only via a high contact to a bounding active vertex, and then is the very next vertex beyond that bound. This uses only the stored extremes. A cut away from both ends has no such contact. For an $E$ pin the two polygon flanks of its support block are also retained. The code adds missing vacant legs and missing contacts (1) separately. All other internal pairs were paid for in §1.
3. Enumerate 0, 1 or 2 retained singles per eligible support, add junctions and form (4). Test both endpoints of every candidate polygon pair from step 2, every $E$-polygon flank and every $E$-$E$ pair. For list erasure only, all opposite cut pairs on a common jump can be treated as high, since any such tested pair would already be internal; this only weakens the filter. Active high incidences are exact. For the resulting pool use its count with the $E$-$E$ part bounded also by half the sum of its degrees capped individually at two, rounded down. For $q=0$, this proves the no-cut bounds in the theorem without the middle test of §3.
4. For $q>0$ the required pool bound is $T=a+e'+q-r_*$, with $r_*$ as in the theorem. If the preceding count exceeds $T$, try **every** subset of $T+1$ pool pairs. At each pin with at least three chosen neighbors require some two among them to be possible extremes, testing §3 on all remaining neighbors. This is necessary even if the true neighborhood is larger. Every tested subset fails at some pin, so adding $c-q$ from §1 gives the claimed $a+c+e'-r_*$ bound.

The mask counts for $q=0,1,2,3$, the no-cut maxima and the numbers of oversized subsets rejected are:

| mask | counts by $q$ | no-cut maximum | subsets rejected |
|:--|:--|--:|--:|
| F | 24, 108, 162, 81 | 13 | 81 |
| F- | 1044, 4704, 7065, 3537 | 18 | 778 |
| H | 72, 324, 486, 243 | 16 | 3 |
| K | 72, 324, 486, 243 | 14 | 0 |

These are counts of necessary masks (including unrealizable ones), not counts of point sets. Full checker output is in [replay.txt](replay.txt).
