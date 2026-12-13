# Third-distance rarity for every strict regular even diameter layer

Let $S$ consist of $n$ distinct planar points with largest distinct lengths $D>1$ and one. Suppose the **exact set** $A$ of all diameter endpoints is a regular $k$-gon for an even integer $k=2h\ge6$. Center it at zero. Put
\[
 \theta=\pi/k,\qquad R=D/2,\qquad
 r=\sqrt{1-R^2\sin^2\theta}-R\cos\theta .
\]
Write $\mu$ for multiplicity in unordered pairs.

**Theorem.** Suppose $r>1/2$. If $\mu(1)>n$, the third-largest distinct length $d$ exists and
\[
                          \mu(d)\le n-1 .
\]
In particular at least two lengths occur at most $n$ times each. No symmetry at all is required of the points outside $A$.

In fact the bound improves by one per extra connected component of the unit cuts within a given pair of opposite angular gaps, as made precise below. This closes the strict $k\ge6$ class of the [finite profile bound](../strict-regular-even-finite-profile-1979/theorem.md) without a search over coordinates or occupancy profiles. This theorem does not concern arbitrary diameter endpoints, the square, or the non-strict case.

## 1. The two ledgers

Write $F=S\setminus A$. A **cut** is a unit pair within $F$. Partition $F$ as follows:
* $C$: the endpoints of cuts;
* $E$: the other sites with a unit neighbor;
* $I$: the remaining sites.

Set $c=|C|,\ e=|E|,\ i=|I|$, and use $B=C\cup E$ and $H=A\cup C$. In particular every site of $I$ is within $d$ of every site, and every site of $E$ is within $d$ of all of $F$. We use the same letter $H$ for the polygon on those vertices when referring to its sides. We write $XY$ also for the distance between sites $X,Y$.

We assume unit richness throughout. Here are the basic geometric facts. The set $F$ is in
\[
              K=\bigcap_{P\in A}\overline B(P,1).
\]
The maximum norm in $K$ is $r$, attained just on the angular midrays of the $k$ active gaps. This follows by taking the active points closest in angle to the ray opposite a given point. A boundary site has one active unit partner, or two at a **junction** on a midray. The equation
\[
                R^2+r^2+2Rr\cos\theta=1
\]
and $R,r>1/2$ give $R\cos\theta<1/2$, and the largest active chord below $D$ is $x=2R\cos\theta<1$. We use the [third-rank separation theorem, 1902](../regular-even-third-rank-separation-1902/theorem.md), whose assumptions are exactly met: the entire active layer is regular even, $x<1$, $\mu(1)>n$ and $r>1/2$. Thus
\[
                       d>x=D\cos\theta .
\]
In particular there are **no** active pairs at $d$ or one. We have $D<\sqrt2 d$ and $D^2<1+d^2$. Also $t=\max(R,r)<0.536$: $t^2+t\cos\theta<3/4$ and $\cos\theta\ge\sqrt3/2>0.866$.

Every vertex of $H$ is strictly exposed in $S$, by the enclosing diameter disk about an active mate or the unit disk about a cut partner. A cut crosses every disjoint unit edge and every diameter in relative interiors. Indeed, with its ends at $(\pm1/2,0)$ all other sites lie in the two unit disks and have first coordinates strictly between $-1/2,1/2$. Two of them on one closed side of the cut are at distance strictly less than one: if the higher of two on the upper side is $(u,v)$, their squared distance is strictly less than $(|u|+1/2)^2+v^2\le1$. Use reflection on the other side.

The $h$ pairs of opposite open angular gaps are called **jumps**. A cut joins the two gaps of a jump since it separates every diameter. Use the notation
\[
  P_0,\ X_1,\ldots,X_s,\ P_1,\ldots,
  Q_0,\ Y_1,\ldots,Y_l,\ Q_1,\ldots,\qquad Q_a=-P_a
                                                               \tag{1}
\]
in forward order on $H$. Here $P_0,P_1$ are consecutive in $A$, and the $X,Y$ are in $C$. An occupied jump has both lists nonempty, a vacant jump neither. Write $v$ for the number of vacant jumps.

The cut cells $(u,w)$ with $X_uY_w=1$ are ordered coordinatewise by crossing, and all indices occur. They start at $(1,1)$, end at $(s,l)$ and advance by $(1,0),(0,1)$ or $(1,1)$. A simultaneous step separates two components; each component is a staircase of the first two kinds of steps. If $g$ denotes the component count in this jump, the number of cuts is $s+l-g$. Write
\[
                        \ell=\sum_{\rm occupied}(g-1).
\]
The four possible active unit contacts in an occupied jump are
\[
             P_0Y_1,\quad Q_0X_1,\quad P_1Y_l,\quad Q_1X_s .
                                                               \tag{2}
\]
This is the corner rule of [1938, §1](../regular-even-dense-gap-1938/theorem.md): only the opposite bounding vertices can be active unit partners, and a later contact to the starting vertex would fail to cross an earlier cut, with the reverse rule at the end. Let $a$ count the contacts **missing** from (2) over all occupied jumps.

A selected junction in an occupied jump belongs to $C$, as its two active unit edges could not otherwise both cross a cut there. A vacant jump has at most one junction site since $2r>1$. Write $j$ for the number of junction sites of $E$, all in vacant jumps. We have
\[
 \begin{split}
 n&=2h+c+e+i,\\
 \mu(1)&=c+e+3(h-v)-\ell-a+j,\qquad
                  i+\ell+a+3v-j\le h-1 .                       \tag{3}
 \end{split}
\]

We will prove the independent $d$-ledger
\[
                   \mu(d)\le c-(h-v)+a+2h+e+2i+2v-j .            \tag{4}
\]
Subtracting $n$ and using (3) gives $\mu(d)\le n-1-\ell$.

## 2. Visibility, order and slots

We use the [acute scan, 1899](../exposed-targets-pinned-distance-degree-1899/theorem.md): at a pin with a partner at length $L$, scan to one side in increasing angular deviation from that ray within $\pi/2$. Once a target at distance below $L$ has a witness disk of radius at most $L$ enclosing the whole set with that target on its boundary, every later target is strictly nearer. The disk's center need not be a site. Call a site with such a witness at $L=1$ **visible**.

Every vertex of $H$ is visible: a cut partner suffices in $C$, and for $P\in A$ take the point of norm $1-R$ on the opposite ray. It covers $A$ at radius one by the triangle inequality and $F$ by convexity along the segment from zero to $-P$. A junction is also visible: take the point of norm $1-r$ on its opposite ray. It covers $F$ by the triangle inequality, and covers $A$ since
\[
      (1-r)^2+R^2+2(1-r)R\cos\theta
               <r^2+R^2+2rR\cos\theta=1 .
\]
Any $d$-neighbor of a site of $I$ is visible as well.

The following order details allow external pins. For a polygon on $H$ or $H$ with another visible site inserted, a side's supporting line is at distance at least $R\cos\theta$ from zero. Two sites in its closed outer half-plane have squared distance at most
\[
      4(t^2-R^2\cos^2\theta)<d^2 ,
\]
by applying the parallelogram identity to their sum and difference and using $t<0.536$ and $R\cos\theta>\sqrt3/4$. Thus for an external pin, near-chain sides and sides on tangent lines have both endpoints excluded as targets at distance at least $d$. Rays to targets at least $d$ follow polygon order on the far chain: rays meeting a convex polygon from outside form a sector of width below $\pi$, and the last intersection on each ray traces this chain in order. For an interior pin the order is cyclic; on a side use the inner semicircle after excluding its ends. A polygon vertex used as pin sees the other vertices in order by strict convexity.

At an active pin the entries of $H$ above $d$ form a block: the mate and any immediate flanking unit contacts in (2). At a cut pin there is the interval of its cut partners extended by any active contacts at its ends, again a block. At an $E$ pin the block consists of one or two active supports, consecutive in $H$ because a junction in $E$ has a vacant jump. Every $d$-target in $H$ is immediately outside the block. Indeed use $L=D$ from an active mate and $L=1$ from a unit partner otherwise. The tested ray has acute deviation by $D^2<1+d^2$, or by the diameter bound at an active pin. Choose the starting partner so there is no intervening unit ray for a nonactive pin. An intervening target below one would be visible, at most $d$ and therefore exclude the proposed target by the scan. This also works with the active scan past any flanking unit entries. Collinear forward-ray coincidences with shorter vertices of $H$ are excluded by their strict exposure.

Give each active point $P$ two directed **slots**, one toward each neighboring vertex $U$ in $H$. A slot can count a pair $UZ=d$ with $Z\in F$ supported by $P$, that is, $PZ=1$. It counts at most one. Indeed the unit rays $PZ$ make deviations at most $\arcsin(t\sin\theta)<\theta$ from the direction to the mate, by the active-support test and projection perpendicular to that direction. The ray $PU$ has deviation at least $\pi/2-\theta$ by the active side and convexity, and at most $\pi/2$ by the diameter bound. Thus distance to $U$ is strictly monotone on the indicated arc, by angular comparison.

We use slots only for the following pairs:
* Every $E$-to-$H$ pair at $d$ uses one slot, by the immediate-neighbor rule, using the nearer flank of the block in polygon order.
* For pairs within $H$, first count separately the $d$-pairs across the two lists of an occupied jump, allowing the bounding active vertices on each list. These are the **internal** pairs of that jump. All remaining $H$ pairs at $d$ use two slots each. Indeed an active pin can reach only into an adjacent gap of its mate: the next active vertex there is below $d$. At a cut pin the only way to reach outside the opposite closed list is to pass a bounding active vertex in the unit block. Thus both ends of such a remaining pair are cut sites and the reverse test gives the second slot.

If choices arise, charge only the slots just described, once per assignment. Write $U_0$ for the total number of unused slots (not the number of unsupported active vertices).

We need a way to certify that a slot $P\to U$ is unused. Suppose a visible $X\in E$ lies strictly between $P$ and $U$ in the augmented polygon. For any proposed $Z$ in the slot, $ZX\le d$ since $X$ has no cut. The ray $ZX$ lies strictly between $ZP$ and $ZU$ if $ZU=d$. Indeed the two sides $PX,XU$ have $Z$ strictly on their inner side by the outer-half-plane bound, using $ZP=1$ and $ZU=d$. The three rays are in one open semicircle: $P,X,U$ have positive projection along $P$ since their polar offsets from $P$ are at most $2\theta$, and $Z$ has negative projection. Thus the scan past $X$ excludes $ZU=d$. We refer to this as **blocking a slot**.

## 3. Middle targets and the two kinds of mark

We adapt the [middle-target and reciprocal counts of 1972, §§3–4](../one-double-missing-diameter-jump-1972/theorem.md). At any pin the $d$-neighbors lie on an arc of angular width less than $\pi/2$ by $D<\sqrt2d$ (unwrap around one ray). If $L,M,N$ occur in this order on that arc and the pin is $Y$, then for every $W\ne Y$
\[
             WM\ge\max(WL,WN)\ \Longrightarrow\ WL,WN>d .       \tag{5}
\]
Indeed put $Y$ at zero. Then $W\cdot M\le\min(W\cdot L,W\cdot N)$, so $-W$ points between the internal bisectors for $L,M$ and $M,N$, giving strictly negative dot products of $W$ with both extremes. In particular a middle target cannot have a second $d$-neighbor in $I$.

A pin in $E$ has at most two $d$-neighbors in $B$. For if three occur, the middle $M$ has an actual unit partner $W$ within one of the extremes since both extremes are nonactive. Formula (5) puts all three on the unit circle about $W$, impossible on a $d$-circle. Furthermore call an edge within $I$ at length $d$ **reciprocal** if each end is an intermediate $d$-target of the other, taking all $d$-targets in $S$. If a pin in $E$ sees an end of a reciprocal edge at $d$, it has at most **one** $d$-neighbor in $B$. Otherwise take those two neighbors and the reciprocal end. If the latter is in the middle, its partner in $I$ contradicts (5) by its enclosing $d$-disk. A middle neighbor in $B$ gives the same unit-circle contradiction as before. Let $z$ count the sites of $E$ with such a reciprocal-end neighbor.

Write $M_{EC}$ here for the number of $E$-to-$C$ pairs at $d$, $M_{EA}$ for $E$-to-$A$, and $M_{EE}$ for pairs within $E$. Then $M_{EC}+2M_{EE}\le2e-z$. There are $4h$ slots. It follows from §2 that all noninternal $d$-pairs not incident to $I$ cost at most
\[
 \frac{4h-U_0-M_{EC}-M_{EA}}2+M_{EC}+M_{EA}+M_{EE}
            \le 2h+e+\frac{M_{EA}-U_0-z}{2}.                  \tag{6}
\]
An $E$-to-active pair in this count can only use a slot of a vacant jump, since only then are two active vertices neighbors in $H$.

At each pin $Y\in I$ mark every $d$-neighbor strictly between the first and last. These neighbors are all strictly exposed by the disk about $Y$. No cut site can be marked: use its cut partner in (5), which sees both extremes within one, and again get three common points of distinct circles. Let $m_A,m_E$ be the numbers of marks in $A,E$, respectively, and $r_0$ the number of reciprocal edges. Summing the degrees at $I$ and subtracting one per edge within $I$ gives an upper bound for all pairs at $d$ incident to $I$:
\[
                           2i+m_A+m_E+r_0 .                     \tag{7}
\]
This uses only that a nonreciprocal edge within $I$ contributes at most one mark.

Here is the exact meaning of the remaining marks at an active site $P$, with $Q=-P$.

* If $P$ itself is marked, both its slots are unused. In fact $P$ cannot have a unit partner in $F$; such a partner sees both extremes within one, and (5) with that partner gives a three-point unit-circle contradiction. Taking $Q$ in (5) shows that the two extremes are both unit from $Q$, and both are in $B$ since active pairs are not unit.
* A marked $X\in E$ with $XQ=1$ requires $P$ as one extreme. If not, both extremes are within one of $Q$ and the same three-point contradiction applies at $Q$. In particular a marked junction requires both opposite active vertices as extremes.

On the unit arc supported by $Q$, the radial point $P_*=(1-R)P/R$ is strictly inside every enclosing $d$-disk centered in $I$, by strict convexity along $QP$. The intersection of that unit circle with such a disk is a short arc. Consequently on each side of $P_*$ only the selected position **farthest along** that side can be tight, simultaneously for all such pins. In particular only one position on each side can be marked. A marked active vertex $P$ uses both these positions as extremes, one on each side. It cannot coexist with any marked $E$ site supported by $Q$: that would need $P$ extreme at another pin, impossible by (5).

A marked $E$ site supported by $Q$ lies on the boundary of $K$ in one of the angular gaps incident to $P$, not on its ray because of $P_*$. Being strictly exposed, it lies between $P$ and the first $H$ neighbor in that direction: if the jump is occupied its unit edge to $Q$ must cross the first cut. Thus it blocks that directed slot by §2. A marked junction in a vacant jump blocks both incident slots facing into its own gap, but its mark is counted just once.

## 4. Reciprocal placements

A reciprocal edge $W W'$ has both ends strictly exposed. All sites lie in the intersection of the two $d$-disks about its ends. By the same half-lens argument as for a cut, every disjoint pair of length at least $d$ must cross this edge. The endpoints therefore belong to opposite open active gaps, by the diameters. In an occupied jump the possible placements in (1) are exactly restricted to:
* the two open intervals before the first cut ends, or after the last ends;
* the two corresponding open intervals at a simultaneous step of the staircase.

Indeed every cut cell must have both indices strictly before the reciprocal endpoints on their respective lists, or both after. A break in the cut list permitting the placement must therefore advance both coordinates. Call each such pair of open intervals a **placement**; in a vacant jump there is just one placement, the two entire open gaps.

At most one reciprocal edge can use any one placement. We give the details also for occupied jumps. A $d$-edge from $W$ crosses every disjoint diameter and every disjoint cut. Otherwise the endpoints are four strictly exposed vertices, and for a diameter the crossing diagonals would have sum at most $d+1$ rather than strictly above $d+D$. Here the diagonal through $W$ is at most $d$, and the other cannot be a diameter by uniqueness of mates. For a cut the diagonal-sum bound is again $d+1$, now because both cut vertices are in $F$. So all $d$-targets of $W$ are in the closed opposite placement interval: the two bounding diameters of the jump give the closed opposite active gap, and the cuts immediately before and after the placement, when present, trim it to this interval.

In that interval $W'$ is bracketed by two extreme targets $L,N$ of $W$, in forward hull order. Neither is in $I$ since $W$ itself is marked by $W'$. Each is thus the corresponding $H$ endpoint, or an $E$ site in the open interval. In the latter case a later extreme $N$ must be supported by the terminal active vertex on the $W$ side: only the two bounding active supports are possible and the unit edge crosses $W W'$. The earlier extreme has the reverse rule. A second reciprocal edge in this placement must be disjoint by (5). If its end on the $W$ side follows $W$, its other end follows $W'$ by crossing but precedes $N$, using the unit edge to the terminal active vertex if $N$ is not the interval endpoint. This prevents crossing the $d$-edge $WN$, a contradiction. Reverse for the other order.

There are two immediate losses at an occupied placement with a reciprocal edge. At the start, $P_0Y_1,Q_0X_1$ are both strictly below $d$: neither would cross the reciprocal edge. Similarly at the end. At a simultaneous step
\[
                (u,w)\longrightarrow(u+1,w+1)
\]
the two pairs $X_uY_{w+1},X_{u+1}Y_w$ are strictly below $d$ for the same reason.

For a vacant jump with a reciprocal edge, there is no selected junction there: its two unit edges would have to go across the reciprocal line to opposite sides. Also no slot of the jump is used. Indeed a pair charged to $P_0\to P_1$ would have one endpoint $P_1$ and the other supported by $P_0$, hence on the same side of the reciprocal line as $P_1$, which gives distance below $d$. This works at all four slots.

**Extra degree credit in that vacant jump.** Each marked $E$ site $X$ there contributes to $z$ in (6). For example suppose $X$ lies in $P_0P_1$ in angular order, supported by $Q_0$. It precedes $W$ in this gap by crossing of its unit edge with $W W'$. The earlier extreme target of $W'$ is either an $E$ site on this side supported by $Q_0$, or $P_0$ itself. In the first case it is $X$ by the unique farthest selected position on this half-arc from §3.

In the second case $P_0,W$ are both $d$-targets of $W'$. If $X$ is tight at a pin $Y\in I$, then $Y=W'$. Indeed $X$ is strictly on the opposite side of the line $P_0 W$ from $W'$ by strict hull order. It lies inside or on the circular cap bounded by that segment and the minor arc on the $d$-circle at $W'$. Every other closed $d$-disk containing $P_0,W$ contains the open minor arc strictly: its intersection with the circle is a short closed arc containing both endpoints. By convexity it contains the entire cap strictly off the chord. Thus no other such pin can be tight at $X$. In either case $XW'=d$ as claimed. The credits in $z$ are distinct because a marked site is used once and lies in just one angular gap.

## 5. Internal pairs, and why a marked single costs an actual candidate

In an occupied jump let $a_*$ count its missing contacts from (2), and $\eta_*$ count the pairs from (2) **strictly below $d$**. Let $\beta_*$ be twice the number of simultaneous steps at which a reciprocal edge is placed. We prove that internal pairs at $d$ in this jump number at most
\[
                        s+l-1+a_*-\eta_*-\beta_* .              \tag{8}
\]

For a cross-list pair $X_uY_w=d$, the cell must lie immediately outside both its row and column unit intervals by §2. Thus for a missing cell immediately before its row interval and after its column interval the cells $(u,w+1)$ and $(u-1,w)$ must be present. The opposite reading reverses the roles; the order of cells forces these two directions of approach. Inside a component this is the unoccupied corner of a turn in the staircase (the fourth cell cannot also be occupied, by crossing). At a simultaneous step there are just the two candidates listed in §4.

A component with $m$ vertices has $m-2$ steps, hence at most $\max(0,m-3)$ turns. Call it small if $m=2$. Write $s_0$ for the number of small components, and $s_L,s_R$ for the indicators that the first and last components are small. This gives at most
\[
       s+l-3g+s_0+2(g-1)-\beta_*
\]
cross-list pairs. The active end contributions from (2) are exactly $a_*-\eta_*$. In addition, at the start only $P_0Y_2$ and $Q_0X_2$ could occur if the indices exist. The former requires $P_0Y_1=1$ and, by the reverse immediate-neighbor rule, $X_1Y_2=1$. The latter requires the first step to increase the other coordinate. Thus there is at most one extra, and none with a small first component. The same holds at the last end. Active-active pairs are absent. This proves (8) since $s_0-s_L-s_R\le g-1$, also when $g=1$. Summing, with $\eta,\beta$ denoting the respective totals, gives the internal bound
\[
                           c-(h-v)+a-\eta-\beta .               \tag{9}
\]

We now show that each $E$ mark in an occupied jump forces one of the **specific** losses in $\eta$. For the first slot on the $P_0$ side, a marked $X\in E$ lies strictly between $P_0$ and $X_1$ on the full hull. Its unit contact is $Q_0$. We claim
\[
                               P_0Y_1<d .                       \tag{10}
\]
Suppose $P_0Y_1\ge d$. We also have $X_1Y_1=1$. Translate $Y_1$ to zero. The point $X$ is a positive combination
\[
                       X=\lambda P_0+\tau X_1,\qquad
                 \lambda,\tau>0,\quad\lambda+\tau>1.
\]
Indeed the four distinct exposed vertices are in the order $P_0,X,X_1,Y_1$, so the diagonal $Y_1X$ passes through the open segment $P_0X_1$. The marking pin $Z\in I$ is within $d$ of both $P_0,X_1$, giving
\[
                      2Z\cdot P_0,\ 2Z\cdot X_1\ \ge |Z|^2 .
\]
As $Z\ne0$, we get $2Z\cdot X>|Z|^2$, or $ZX<Y_1X\le d$, impossible. The last inequality uses that $X$ participates in no cut. This proves (10), and likewise at the other three corners. The losses are distinct, by uniqueness in §3 and the separate identities of the four pairs in (2). This comparison needs no claim about the diameter of the continuous intersection $K$.

## 6. Balancing the ledgers

Adding (6), (7), (9), it remains for (4) only to verify
\[
            m_A+m_E+r_0-\eta-\beta+
                        \frac{M_{EA}-U_0-z}{2}\ \le\ 2v-j .    \tag{11}
\]
We debit each active mark as two halves, one to each incident slot, both unused. Each ordinary $E$ mark is charged in its angular gap to the slot blocked in §3. A marked junction is treated separately. The active and ordinary mark debits never use the same slot by §3.

* **Occupied jumps.** The reciprocal edges at simultaneous steps are paid by $\beta$. At each end of a jump take the two slots directed into it there. The unused-slot credit $1/2$ per slot pays all active halves and half of each $E$ mark there. If there are $m$ such $E$ marks, then $m\le2$, and (10) supplies at least $m$ losses in $\eta$ at this end. If a reciprocal edge uses the end, there are **two** losses there by §4. Thus even when the losses overlap they cover $m/2$ plus the possible reciprocal surcharge of one. There are no $M_{EA}$ charges at these slots. The contribution is nonpositive.

* **Vacant jump without a reciprocal edge.** Write $u$ for the number of its four unused slots. The contribution from $(M_{EA}-U_0)/2$ is at most $2-u$. Every active half has an unused slot and every marked single a different unused slot. A selected junction leaves both slots facing into its own angular gap unused by visibility and the blocking rule. No other site in this gap can be marked in $E$, since the junction is farthest on each of the two corresponding half-arcs. If unmarked, its two slots can carry at most two active halves; if marked, they can carry no active half since both incident active vertices must be extremes at the marking pin and cannot be marked elsewhere by (5). Thus in either case these two slots carry at most one unit of marks, leaving one of the $u$ credits for the junction itself in $j$. This gives at most two minus the selected-junction indicator, as required.

* **Vacant jump with a reciprocal edge.** There is no selected junction, all four slots are unused, and each of its $m$ marked singles supplies one of the distinct $z$ credits from §4. With $w$ active halves here we have $w+m\le4$. Thus its cost is at most
\[
                       -2+w/2+m+1-m/2\le1 .
\]

This proves (11), hence (4) and the theorem by (3). $\square$

## Context and reproduction

The cut staircases, angular scan and slot principle are related to the [two-diameter proof, 1965](../two-disjoint-diameters-fully-marked-cuts-1965/theorem.md) and [its sparse staircase lemma, 1967](../two-diameters-sparse-staircase-contacts-1967/theorem.md). The latter results' two-diameter hypotheses are **not** invoked here. We proved the required estimates for the present polygons, including the additional disconnected and vacant-jump charges. No historical priority, formal verification or external peer review is claimed.

Run `python3 -IB verify.py` and compare with [replay.txt](replay.txt). The finite enumerations check bookkeeping and small staircases, not the geometric theorem or a discretization of planar sites.
