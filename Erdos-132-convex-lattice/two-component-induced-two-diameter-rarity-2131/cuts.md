# The occupied case

Use [the notation and unit lists](theorem.md). By reflection assume the left jump is occupied. Let $q\in\{1,2\}$ count occupied jumps. We will prove $\mu(d)\le n$ for both path lengths in the unselected case.

## 1. Scales and a short-jump exclusion

We have $D^2<1+d^2$. Indeed the four cross distances between $PU$ and $AB$ are $PA,PB,UA,UB$. At most one is unit (only $UA$ when $t=2$ and the right jump is vacant), none is a diameter, and their squared sum is at least $2D^2$ by the midpoint identity. Thus $3d^2\ge2D^2-1=1+2p>3p$.

Every occupied jump contains at least three cut sites. We verify this directly using the local lens argument of [1963](../matching-junction-locality-1963/theorem.md), not its matching hypotheses. In cyclic order write the two lists as $R,Z,S;\ L,T,M$, where $RL=SM=D$, $RM,SL\le d$, $RS,LM\le1$. If both lists have one cut site then
\[
             ZL=ZM=TR=TS=ZT=1.
\]
The closed exterior side of $LM$ contains $T$, with its orthogonal projection strictly inside $LM$: apply comparison (1) of 1963 at $L,M$ with witnesses $R,S$ (both within one of $T$, of one another and of their opposite ends). So in the lens of unit disks at $L,M$ the farthest point from $T$ is the corner $Z$. Indeed any smooth extremum maximizing on a circle would be along the ray pointing away from $T$ at its center, outside the other disk by the projection test; the farther corner is opposite $T$ across $LM$ by the strict order.

Let $O$ be the midpoint of $RS$, $r=OT=\sqrt{1-RS^2/4}$. By $D^2+d^2\le2$ we have $OL,OM\le r$. The lens contains the disk of radius $1-r$ at $O$. Its farthest point from $T$ is at distance one, hence would be $Z$, forcing $OZ=1-r$. To have $ZL=ZM=1$ then requires equality via $O$ to each of $L,M$, making both the same point. This is impossible.

## 2. The immediate-flank rule

We apply just the local argument of [2113, slots §2](https://github.com/blakestone-x/math/blob/434313f490669e5911f2530385a9ea099df6d10f/Erdos-132-convex-lattice/connected-high-deficit-diameter-tree-rarity-2113/slots.md), not a one-component conclusion.

At a pin in $\mathcal H$ its targets there at distance at least one form a consecutive block: mates with flanking units for an active pin, the cut interval with its active contacts for a cut pin. This follows by reading the lists in the main proof. For an $E$ pin its one or two unit supports form such a block as well; any ordinary junction lies across an empty gap. Each target at $d$ in $\mathcal H$ must immediately flank the block.

Here are the checks. At an active pin use the [acute scan, 1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) from a diameter mate, at scale $D$. Every other vertex has an enclosing disk of radius at most $D$ touching it, supplied by a mate or cut partner. For a cut or $E$ pin start at a unit contact and use scale one: each cut vertex has a cut partner as a unit witness, and each active vertex has an enclosing unit disk touching it. For the latter use [2101, geometry §1](../high-deficit-forest-induced-budget-2101/geometry.md), either the seam witness of a mate of a pivot, or a radial unit step toward a leaf mate. In the radial case every inactive site is within one of the step by convexity from the two endpoints. No intermediate leaf is present. The angle to any potential $d$-target from the starting ray is acute by the cosine law, using $D^2<1+d^2$ at unit scale. In the acute scan an intervening vertex beyond the block would be at distance at most $d$, forcing the later target strictly shorter.

For the angular order at an $E$ pin, all actual sides of $\mathcal H$ have length at most $d$ by the lists above (when $t=2$ and $UA=1$, its gap is subdivided by $Z$). On the outer closed side of each edge, both its endpoints are closer to such a pin than their separation:
* For mates of one pivot or consecutive cuts sharing a cut partner, the common witness is on the inner side at equal distances at least one. In coordinates with ends $(0,0),(l,0)$, witness $(l/2,h)$, $h>0$, a pin $(x,y)$ with $y\le0$ within one of the witness has $x^2+y^2\le lx$. This gives both strict comparisons since the pin differs from the ends.
* For a vacancy use the two facing mates; for an active-to-cut side use the active's facing mate and the cut's opposite cut partner. In each case these are distinct witnesses within one of each other, of the opposite endpoints and of the pin. For active-to-cut sides the first or last cut cell gives the opposite partner, and the required active cross distances are the bounding contacts or missing leg. The witnesses lie on the inner side and each is at least one from its own end. Apply [1963, comparison (1)](../matching-junction-locality-1963/theorem.md).

Consequently for an external pin all targets at least $d$ lie on the far chain, ordered by rays from the pin in an angular sector of width at most $\pi$. A tangent edge loses both endpoints, a pin on a side uses the inner semicircle and an interior pin uses the cyclic order. This justifies the scan also for the $E$ pins.

We use the following uniqueness rule. A directed side $L\to M$ of $\mathcal H$ with $L$ active can carry at most one site $J$ satisfying $LJ=1,MJ=d$ among polygon and $E$ candidates together. Indeed all such rays lie in the same strictly convex angle at $L$, by the closed-outer-side comparisons for $E$. There is at most one such ray by the cosine law applied from side $LM$, and the unit length fixes the site.

## 3. Counting

Call a pair internal if it goes between the two opposing closed lists of one jump. In a vacancy there is no internal $d$-pair. For an occupied jump with $c_j$ cut sites, there are at most $c_j-1$ internal $d$-pairs. Indeed a nonunit cut cell at $d$ must immediately flank its staircase interval in both row and column. It corresponds to a turn (the cells immediately to the left and below, or right and above, are on the staircase, with their common corner), hence there are at most $c_j-3$. At the first end there is at most one extra active-to-cut pair: $LZ_2$ needs $Z_2T_1=1$, while $RT_2$ needs $Z_1T_2=1$, requiring opposite first steps. Likewise there is at most one at the final end. A leg at $d$ needs both lists singleton by the two flank tests, already excluded. Thus the aggregate internal bound is $c-q$.

Here are all remaining possible polygon pairs at $d$. These are upper lists; no simultaneous attainability is required. The subscripts $f,l$ continue to allow coincident first and last indices.

| $t$ | $q$ | Noninternal candidates |
|---|---|---|
| 2 | 1 | $PB,\ QZ_l,\ QT_f,\ Z_fU$ |
| 2 | 2 | $PX_f,\ QZ_l,\ Y_lT_f,\ Z_fX_l$ |
| 3 | 1 | $AU,\ PB,\ QZ_l,\ QT_f,\ VT_l,\ Z_fV$ |
| 3 | 2 | $PX_f,\ QZ_l,\ VT_l,\ Y_fU,\ Y_lT_f,\ Z_fX_l$ |

To see completeness, an outside target at a cut pin must come immediately beyond a bounding contact. Thus the left jump supplies $Z_f$ past $B$, $Z_l$ past $P$, $T_f$ past $A$ and $T_l$ past $U$; reflect for the right jump if occupied. Keep a pair only when the reverse pin also has it as a flank. In particular when $t=2$, $T_l$ past $U$ points to $B$ or $X_f$, neither with reverse flank $T_l$; the same holds at $Y_f$ past $V=U$ if present. For the active pairs the blocks are explicit. At $A,B$ they are respectively
\[
  (X_l,B,T_f),\quad (Y_l,A,Z_f),
\]
with $X_l,Y_l$ replaced by $V,Q$ in a right vacancy. At $P$ the block is $(Z_l,U,[V])$; at $Q$ it is $(U,[V],X_f)$ with $X_f$ replaced by $B$ in a vacancy. At $U$ use $(T_l,P,Q)$, extended by $Y_f$ or $A$ when $t=2$. At $V$ when distinct use $(P,Q,Y_f)$ with $Y_f$ replaced by $A$ in a vacancy. Intersecting the two flank requirements gives only the active pairs displayed above, apart from internal ones.

For $t=3$ there are no singles. When $q=2$, $E$ is empty, and $(c-2)+6\le n$. When $q=1$ there is just one $E$ junction; at most two polygon targets flank its block. Hence
\[
                         \mu(d)\le(c-1)+6+2=c+7=n.
\]

For $t=2$ all singles are supported by $U$. Their possible polygon targets at $d$ are $Z_l$ and either $X_f$ or $B$. Together they contribute at most two pairs by uniqueness of $U\to Z_l$ and $U\to X_f$ or $U\to B$. If $q=1$ there is also one junction.
* A junction at $Q,A$ can only target $P,Z_f$. These use $Q\to P$ and $A\to Z_f$, already budgeted for $PB$ (since $QB=1$) and $Z_fU$ (since $AU=1$).
* A junction at $U,B$ can only target $Z_l,T_f$. Its first slot is included in the two single slots, and $B\to T_f$ is budgeted for $QT_f$ since $QB=1$.

Thus in either occupation pattern the total for noninternal polygon pairs and $E$-to-polygon pairs is at most $4+2$. Within $E$ all distances are at most $d$, so there are at most $e$ pairs at $d$ by the planar diameter bound (or order the directed diameter pairs monotonically by crossing as in 2101 §1; in a half-period each step increases at least one coordinate). Therefore
\[
                         \mu(d)\le c-q+6+e\le c+5+e=n.
\]
This proves the occupied cases. $\square$
