# Scale, flanks and the short-tree ledger

We use [the profiles, notation and orders](theorem.md) and the geometric lemma of [2101](../high-deficit-forest-induced-budget-2101/geometry.md). The following are local arguments. In particular we do not apply a four-component theorem to a single component.

## 1. Scale

We show
\[
                 d^2>1/2,\qquad D^2<1+d^2 .                       \tag{3}
\]
The second follows from the first and $p\le\delta$. Use repeatedly that the sum of the four squared cross distances between two pairs equals the sum of their squared lengths plus four times the squared distance of their midpoints.

**Profile 4.** Write
\[
 U=(u,0),\quad T=(-u,0),\quad P=(-w,s_0),\quad R=(w,s_0),\quad
 s_0=\sqrt{1-(u-w)^2},\quad p=4uw .
\]
Indeed $PU=TR=D$, $PT=UR=1$; subtraction and the common side of $UT$ give the coordinates. In particular $u,w>0$. Vacancy would give $2u=2w=1$ and $p=1$, impossible. Hence $2u,2w\le d$. If $s=r=1$, (1) places $X_1$ at unit distance from $T,P$ and $Y_1$ at unit distance from $U,R$. These are the inward equilateral apices: e.g. $X_1$ must have positive abscissa, since $X_1T=1$ and $X_1U<1$. The two apices are reflections, at distance
\[
                 \sqrt3 s_0-(u+w)>1 .
\]
For the inequality put $q=u+w,\ z=|u-w|<q$. We have $2q(q+z)\le1$ by $(q+z)^2\le d^2\le1-p$ and $p=q^2-z^2$. If $q\le1/2$ then $s_0>\sqrt3/2$. Otherwise $q\le1/\sqrt2$ and $z\le1/(2q)-q$, so
\[
      3s_0^2-(1+q)^2\ge 5-4q^2-2q-\frac{3}{4q^2}>0
\]
by strict concavity, zero at $1/2$ and positive at $1/\sqrt2$. This excludes the singleton pair of lists. If $r\ge2$, the cross distances between $QU$ and $X_1Y_1$ are all at most $d$ by (1), since $Q$ has no unit in $\mathcal H$ and $UY_1$ is not a contact. For $s\ge2$ use $QT$ and $X_sY_r$. Thus $4d^2\ge D^2+1>2$.

**Profiles 6 and 7.** In the occupied case the cross distances between $PU,RT$ are all at most $d$, giving $4d^2\ge2D^2$. In the vacant case the cross distances between $PU$ and $VZ$ (6) or $WZ$ (7) include one unit, with the others at most $d$. Hence $2D^2\le1+3d^2$.

Put $a_*=PT$, $b_*=RU$ in the vacant case. They are at most $d$. By $PR=UT=1$ and $PU=RT=D$, the configuration of these four points has coordinates
\[
 P=(a_*/2,H),\ T=(-a_*/2,H),\
 R=(b_*/2,0),\ U=(-b_*/2,0),
\quad H^2=1-(a_*-b_*)^2/4,\quad a_*b_*=p .
\]
Indeed $P,T$ are on the same side of $RU$, with swapped distances to its ends. Now $V$ is the equilateral apex on $PR$ toward $U$, and $W$ that on $UT$ toward $P$, by the cyclic order and the four diagonal units. Their ordinates both equal $H/2+\sqrt3(a_*-b_*)/4$ and their separation is $\sqrt3H-(a_*+b_*)/2>0$. Equating it to $D$ and squaring gives
\[
               2D^2=D(a_*+b_*)+(a_*+b_*)^2,\qquad a_*+b_*=D .
\]
If $d^2\le1/2$, then $2D^2\le1+3d^2$ gives $p\le1/4$. But $(1/\sqrt2-a_*)(1/\sqrt2-b_*)\ge0$ gives $D^2\le2(1/2+p)^2<1+p$ for $0\le p\le1/4$, impossible. This finishes (3).

## 2. Immediate flanks

At an active pin in $\mathcal H$ the diameter mates form a consecutive block, possibly extended by a flanking unit on either side; at a cut pin the block consists of its consecutive cut partners extended by its contacts in (1). An $E$ pin has one or two consecutive active supports. These descriptions follow directly from the unit lists, the monotone cut staircase and the junctions in 2101. We need the following property in **the full order**: a $d$-target on $\mathcal H$ is immediately outside the pin's block.

Here are details. The [acute scan, 1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) at an active pin starts from a mate at scale $D$. Every other vertex of $\mathcal H$ is on a disk enclosing the set of radius at most $D$, witnessed by a mate or cut partner. A site at length $d$ cannot be beyond an intervening site at length $\le d$, by that scan. All candidate rays are acute to the mate by the cosine law. At a cut or $E$ pin start from a unit contact at scale one and first use the order with $W$ suppressed in 6. At this scale every retained active vertex has an enclosing witness by 2101, geometry §1 (each is a mate of a pivot); each cut site has a cut partner as witness. Condition (3) makes every candidate ray acute to the starting unit ray.

For an $E$ pin not necessarily in the polygon we justify the angular order. Every side has length $\le d$. For a seam its ends share a witness at distance $D$ (the common pivot); two cut endpoints may likewise share a unit witness. With the ends $(0,0),(b,0)$ and witness $(b/2,t)$ on the inner side, a pin $(x,y)$ with $y\le0$ within distance one of the witness satisfies $x^2+y^2\le bx$, $(b-x)^2+y^2\le b(b-x)$, so its distances to both ends are strictly less than $b$ as the pin is distinct from both. On an ordinary side use active facing mates or opposite cut partners. For distinct witnesses both lie on the inner side, are within one of each other, the opposite end and the pin, and see their own ends at distance at least one. Indeed a cut witness or end is inactive, and for two active ends in a vacancy these comparisons are the two unit legs and the opposite side. Hence by [1963, comparison (1)](../matching-junction-locality-1963/theorem.md) the same strict conclusion holds on the closed outer side. This also applies to sides cut into the active gap of length one in profile 4, since the *actual* sides there have a cut endpoint. Thus no tangent or near side from an exterior pin contains a target at least $d$. Such targets lie on the far chain, traced in angular order by the last intersections of rays with the polygon; the angular sector has width at most $\pi$. A pin on a side uses the inward semicircle, and an interior pin uses the cyclic order. This proves the claimed scan in the suppressed order.

In 6 the only inserted site $W$ lies on the minor $D$-arc between $Q,Z$ centered at $V$. Neither $Q$ nor $Z$ has a unit partner among inactive sites, as proved in §3 below without this scan. At every cut or $E$ pin the distances to $Q,Z$ are thus at most $d$, so the distance to $W$ is strictly less than $d$: a disk of radius $d<D$ containing the two ends cuts that circle in a short arc and strictly contains the intervening positions. Neither adjacent vertex being unit at this pin, no $d$-flank is changed on reinsertion.

**Capacity.** A slot $L\to M$ pointing along a polygon side can take at most one pair $MY=d$, $LY=1$. For polygon candidates this follows by the strictly ordered rays in the convex angle at $L$ and the cosine law. For an $E$ candidate the closed-outer-side tests just used put the unit ray strictly inside that same angle. The two sides replacing $QZ$ in 6 require no such test, since $Q,Z$ have no unit partners and $W$ is never tight for an inactive pin by the minor-arc test. Thus capacity holds also between different types of assignment. Each $E$-to-$\mathcal H$ pair uses the indicated slot at its adjoining active support by the immediate-flank rule.

Finally at $X\in E$ any two $d$-neighbors in $B$ are mutually within one, so by (3) their directions are pairwise at angles $<\pi/2$, hence all on an arc of width $<\pi/2$ by unwrapping about one direction. If three occur in order, take a unit partner $Y$ of the middle one. It is different from $X$ and within one of both extremes. On this short $d$-circle arc the middle's distance to $Y$, being at least the two endpoint distances, forces the direction opposite $XY$ inside the arc: this follows from the derivative of the cosine, since between endpoints one needs a maximum. Both extremes are therefore at angles $>\pi/2$ to $XY$, so their distances to $Y$ exceed $d$ and must be one. Three common points of the circles at $X,Y$ are impossible. This proves the degree estimate.

## 3. Where inactive unit partners are impossible

**The selected pivots.** Treat $Q$ and reflect at $Z$ when present. The relevant five-site segment in path notation is $P,U,Q,V,W$ where for profile 4 only read $V=T,W=R$. At the other end read $R,T,Z,V,W$ in 6 and $T,R,Z,W,V$ in 7. In each case the two turn diagonals are unit, and the two preceding and following neighbors in the same row as the selected pivot are the first and last members of the segment.

No cut site can be a unit partner of $Q$ by 2101. If a site $Y\in E$ is a unit partner then
\[
                           YP,YW\le d .
\]
Indeed a double at $P,Q$ or $Q,W$ would use a pivot adjacent to the selection, forbidden by 2101; in 6 the intermediate $W$ cannot support any inactive unit.

Place $U=(u,0), V=(-u,0)$ and $Q=(0,H)$ with $H>0$. Then $P=(-w,s_0), W=(w,s_0)$ by the same subtraction as in §1, since $P,Q,W$ lie on the same side of $UV$. We have $0<u,w\le1/2$ by $UV,PW\le1$, and
\[
 H^2=1+4uw-u^2,\qquad s_0^2=1-(u-w)^2,\qquad
 b_0=H-s_0=\frac{w^2+2uw}{H+s_0}>0 .
\]
But $YQ=1$ gives
\[
 \frac{YP^2+YW^2}{2}\ge 1+w^2+b_0^2-2b_0
                    =1-p+2uw+2b_0(H-1)>1-p .
\]
For the strict inequality only $H<1$ needs checking. Then $w<u/4$, $H+s_0\ge\sqrt3$ and $1-H\le1-\sqrt3/2$, so $b_0(1-H)<uw$. This contradicts $\delta\ge p$. Thus $Q$ and $Z$ have no unit partners of any kind.

**The central vertices.** In 6 and 7 put $V=(0,0), W=(D,0)$. For $L=U,T$ we have $LW=1$, so $2D L_x=p+|L|^2>0$. Any $E$ single $Y$ at $V$ would have $YL\le d$, and hence $2Y\cdot L\ge |L|^2+p=2D L_x$. This requires $Y_y L_y>0$ since $Y_x\le1<D$, incompatible with $U,T$ on opposite sides of $VW$. Likewise in 7 there is no single at $W$ by using $P,R$.

The only possible $E$ supports at $V$ are therefore the actual selected junctions: $J(U,V)$ in both profiles and $J(V,T)$ in 6. The junction $J(U,V)$ lies on the altitude from $Q$ to $UV$, between $Q$ and the chord. Every point $L$ within one of both $U,V$ is on or below its level in the coordinates at $Q$, so
\[
                         |LJ(U,V)|<LQ .
\]
In 6 take $L=T$ and in 7 take $L=Z$; in both cases $LQ\le d$. Reflect for the other junction. In particular no $E$ assignment uses either slot at $V$ in 6. In 7 no $E$ assignment uses either slot at $V$ or $W$: the junction's other support is at one, not at $d$.

## 4. Polygon pairs

Consider an occupied jump. Among the cut cells, a nonunit cell can be at $d$ only if immediately outside the occupied interval in **both** its row and its column. If after the row and before the column, its neighbors to the left and below are cells on the staircase, connected by one turn at their common corner. The reflected case is the same. There is at most one such cell per turn, hence at most $c-3$ for $c\ge3$. At the initial end the only additional active-to-cut internal candidates are $TX_2$ and $RY_2$, and they require respectively a first step advancing the $X$ index or the $Y$ index: e.g. $TX_2$ needs $X_2Y_1=1$ by the scan at $X_2$. Thus there is at most one. The final end likewise supplies at most one. To have $RP=d$ one must pass $RY_1$ and $PX_s$ on the two scans, so $r=s=1$; the same holds for $UT=d$. This proves the bound $c-1$ for $c\ge3$. For $c=2$ only the two legs can add an internal $d$-pair, giving the bound $c$.

Here is the full list of possible **noninternal** polygon pairs at $d$, with their slots. The notation $AB:LM,JK$ means $AB$ uses $L\to M$ and $J\to K$; a single listed slot has weight $+1$. Write $X_f=X_1,X_l=X_s$ and $Y_f=Y_1,Y_l=Y_r$. Empty slot lists are reserved for the single possible diagonal $QZ$ already counted by $\chi$.

| Profile | Occupied | Vacant |
|---|---|---|
| 4 | $QX_l:PQ,\quad QY_f:RQ$ | impossible |
|   | $UX_f:RX_f,TU,\quad TY_l:UT,PY_l$ | |
| 6 | $QX_l:PQ,\quad ZY_f:RZ$ | $QR:PQ,\quad PZ:RZ$ |
|   | $QT:WQ,\quad ZU:WZ$ | $QT:WQ,\quad ZU:WZ$ |
|   | $VX_f:RX_f,TV,\quad VY_l:UV,PY_l$ | $UV:RU,TV,\quad VT:UV,PT$ |
| 7 | $QX_l:PQ,\quad ZX_f:TZ$ | $QR:PQ,\quad UZ:TZ$ |
|   | $VY_l:UV,PY_l,\quad WY_f:RW,TY_f$ | $VT:UV,PT,\quad PW:TP,RW$ |
|   | $RU:WR,VU,\quad QZ:\varnothing$ | $RU:WR,VU,\quad QZ:\varnothing$ |

For verification, in each displayed cyclic order at an active pin take its mates, the unit turns and the indicated units on its ordinary gap. Keep only the two locations immediately outside that consecutive block, and intersect with the reverse test. More explicitly the following are the resulting **one-way** noninternal candidates at active pins before intersecting, for the occupied case. $W$ is included in 6.

| Pin | 4 | 6 | 7 |
|---|---|---|---|
| $P$ | $Y_f$ | $T$ | $Z$ |
| $Q$ | $X_l,Y_f$ | $X_l,T$ | $X_l,Z$ |
| $R$ | $X_l$ | $U$ | $U$ |
| $U$ | $X_f$ | $Z$ | $R$ |
| $T$ | $Y_l$ | $Q$ | $Q$ |
| $V$ | | $X_f,Y_l$ | $X_f,Y_l$ |
| $W$ | | $X_l,Y_f$ | $X_l,Y_f$ |
| $Z$ | | $U,Y_f$ | $Q,X_f$ |

At a cut pin the block is in the opposite list. To leave that list on a $d$-flank requires the bounding contact there. The only possibilities are from $X_f$ past $T$, from $X_l$ past $P$, from $Y_f$ past $R$, or from $Y_l$ past $U$. Use the next vertex past that contact, even if the other end of the list belongs to the same pin. This eliminates any same-list cut pair, and gives the occupied column above. In a vacancy the two outside locations are read in the shorter order with $X,Y$ absent: for 6 they are $ZT,RT,PR,PU,QU,ZV,UT,QV$ respectively at pins $P,Q,W,Z,R,U,V,T$, and for 7 they are $WZ,RZ,PR,QU,RZ,UT,QU,QV$ at $P,Q,W,R,U,V,Z,T$. Here each two-letter entry lists two target vertices. These tests use no assumption on whether the indicated candidate lengths are actually attained.

## 5. Slot sums including the mixed uses at a vacancy

The slots pointing into the ordinary gaps are called ordinary, four in all. The two at each end have owners $P,U$ and $R,T$, respectively. On an occupation the four ordinary weights are nonpositive, since their targets are cut sites and the table has no single-slot ordinary uses.

On a vacancy consider the two ordinary slots $P\to T$ and $U\to R$. A positive use of the first requires $PX=1,TX=d$ for an $E$ site $X$. With $P$ as origin this gives
\[
               2X\cdot T=|T|^2+\delta\ge |T|^2+p=2U\cdot T>0 .
\]
As $|X|=1<D$, this puts $X$ strictly on the $T$ side of $PU$. A positive use of the second similarly puts the other $E$ site strictly on the $R$ side. These cannot coexist: in coordinates $P=(0,0), U=(D,0)$ they would be
\[
 X=(\cos\lambda,\sin\lambda),\quad Y=(D-\cos\kappa,\sin\kappa)
\]
with opposite strict signs and $|\lambda|,|\kappa|\le\arccos(D/2)$ by the opposite disks. Then
\[
 XY^2=D^2+2+2\cos(\lambda+\kappa)-2D(\cos\lambda+\cos\kappa)
     \ge (2-D)^2=1-p+2(D-1)^2>d^2 .
\]
Use $1-\cos(\lambda+\kappa)\le (1-\cos\lambda)+(1-\cos\kappa)$ for opposite signs. The contradiction uses that the two sites are distinct and in $E$. Reflect at the other end.

Thus each ordinary end has sum at most zero **unless** it uses an active pair on one slot and an $E$ site on the other. In that case the sum is at most one. But the table pairs the active use with a nonordinary slot of weight zero that would otherwise be budgeted one: $UV$ at the $P,U$ end, $TV$ in 6 or $RW$ in 7 at the $R,T$ end (here the letters denote directed slots). These are different slots; allocate their one-unit savings to the respective ends. No other payment uses these savings.

We now total the nonordinary slots using the original budget one on those particular companion slots, counting the ordinary totals **after** the indicated offset as nonpositive.

* In 4 there are six nonordinary slots, including two unused at $Q$. The sum is at most $4-2=2$.
* In 6 there are twelve. Four are unused at $Q,Z$, and two unused at $V$ by §3 and the polygon table. The sum is at most $6-6=0$.
* In 7 there are twelve. Four are unused at $Q,Z$. The slots $V\to Z,W\to Q$ are unused by §3 and the table. The two remaining central slots $V\to U,W\to R$ can only be used in the paired entry $RU$, of weight zero. This leaves at most $4-6=-2$.

These are precisely the bounds (2) of [the main proof](theorem.md). $\square$
