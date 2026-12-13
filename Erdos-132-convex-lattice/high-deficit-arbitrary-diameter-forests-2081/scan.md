# The full-rank scan in a diameter forest

Use the notation of [the main proof](theorem.md). An **intermediate leaf** is a mate strictly between the first and last mates in one fan. Below we temporarily suppress these leaves only in an auxiliary polygon and in an intersection of disks. We never move a site, recompute a distance rank on the shortened polygon, or apply a multiplicity theorem to it.

## 1. Geometry and the two polygons

The two ordered rows of a component are the successive row and column indices from one simultaneous step to the next in the scan of [1964 §1](../diameter-matching-support-budget-1964/theorem.md). Use $A$ for the active set and $\bar A$ after suppressing all intermediate leaves. Each suppressed leaf is unique to one fan and has degree one. The graph on $\bar A$ is a union of paths; all diameter endpoints other than these leaves retain their status. The two ends of every row stay. More directly, between simultaneous steps, a new row or column introduces exactly one new vertex, joined to the previous opposite one. These strings are the two appearances of the same component, with their roles exchanged under the half-period shift. Every other component has a diameter crossing all its edges, so the rows are disjoint: the endpoints alternate sides of that diameter. In particular a run of $k$ identical single steps gives $k+1$ consecutive mates on one row. The intervening gaps between components, in opposed pairs, are the ordinary jumps; there is one for each of the $h$ components.

As in [Paths §1](../high-deficit-diameter-path-star-forests-2062/theorem.md), choose a diameter from each component. Disjoint diameters cross, so the matching estimates give
\[
 D\cos(\pi/(2h))\le1,\qquad
 D\cos(\pi/h)\le d,\qquad D<1.084,\quad D^2<1+d^2 .
\]
In fact the strict scan from a mate past the first nonmate puts the second nonmate below one in this matching; this proves existence of $d$ in the **original** set. The estimates use $d$ as an upper bound for these two-step distances. In the full list all distances within one row of a component are strictly below $d$: in either direction from the mate block one passes at least the $h-1$ intervening other blocks before returning to this row. This uses the [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) diameter scan (every other ray is acute to a mate). For the active side and two-step bounds involving several components retain the desired sites on a matching transversal just as in Paths. In particular two vertices on facing ends of successive blocks on the same side have distance $\le d$. The analogous two-block bound uses $h\ge4$.

Fix a fan with pivot $U$, extreme mates $P,Q$ and consecutive list $P=P_0,\ldots,P_{m-1}=Q$. Set $2a=PQ$, so $2a<d$. In coordinates
\[
 P=(-a,0),\quad Q=(a,0),\quad U=(0,H),
 \qquad H=\sqrt{D^2-a^2},\qquad A_*=\sqrt{1-a^2}.
\]
All intermediate leaves run along the minor circular arc of radius $D$ about $U$ in the indicated order. Indeed the diameter rays at $U$ have width at most $\pi/3$ and are in hull order. For any $Y$ with $YP,YQ\le1$ both extreme rays make acute angles with $UY$ since $D>1$. Hence the squared distance to $Y$ is strictly convex as a function of the angle on this arc (constant minus a positive multiple of the cosine). Thus
\[
            YP_i<\max(YP,YQ)\quad(0<i<m-1).                 \tag{S1}
\]
In particular the unit disk intersection $K$ at $A$ is **identical** to that at $\bar A$, and no intermediate leaf has an inactive unit partner or is tight at a pin in $I$.

Put $t=H-A_*=p/(H+A_*)$ and $J=(0,A_*)$. The unit disk at $J$ covers **the full set**, with equality only at $P,Q$. Indeed besides $U$, a site $Y$ not an additional mate of $P$ or $Q$ has $Y_y\le A_*$ and $YJ<YU$. If $YU=D$, then $Y$ is an intermediate leaf and (S1) applied to $J$ gives the strict bound instead. For every additional mate $V$ of $Q$, with $UV=y=2D\sin(\beta/2)$ and $2a=2D\sin(\alpha/2)$, the same computation as [H1 G §1](../high-deficit-one-diameter-hinge-2054/geometry.md) gives
\[
     VJ^2=y^2+t^2-2yt\sin((\alpha+\beta)/2)<1
\]
using $y^2<d^2\le1-p$, $t^2<p^2/3$. The order used here follows from crossing $PU$ and $QV$ and the common rows; the computation needs no adjacency of $U,V$. Reflect at $P$. Thus $J$ is a strict transverse junction between $P,Q$. **It cannot be selected when $m\ge3$**: for an intermediate leaf $L=(s,-b)$,
\[
 b=\sqrt{D^2-s^2}-H\in(0,D-H],\qquad
          LJ^2=1-2tb\in(d^2,1),                              \tag{S2}
\]
since $2(D-H)<H+A_*$ and $\delta\ge p$.

Every retained center neighboring a pivot in the compressed path therefore has a radius-one witness and a positive support arc. At the remaining centers take the radial unit step to a leaf mate: all sites except the other mates see both ends within one, the leaf itself is at distance $D-1$ and for any other mate the squared distance to the step is $(D-1)^2+$ the squared mate separation divided by $D$, strictly below one by $d^2\le1-p$. Thus all arcs at retained centers are positive. Their order and two-support junctions, the terminal wings, and clipping at interior pivots are as in Paths §1 on the compressed path. The central interval at any pivot refers to its **extreme** rays.

Write $C$ for the cut sites. Use $\mathcal H=A\cup C$ and $\bar{\mathcal H}=\bar A\cup C$ in cyclic order. All of $\mathcal H$ are exposed at scale $D$, the cut sites being witnessed by their unit partners. All of $\bar{\mathcal H}$ are visible at scale one by the preceding proof. A cut crosses every diameter and every disjoint unit by the half-lens test, hence lies across an ordinary opposed gap pair: its ends cannot separate two consecutive mates of the same pivot, as both diameter edges must cross. An outer contact into a cut list must use the facing endpoint; this follows by crossing all disjoint diameters and the remaining cuts, as in Paths §2. In particular no newly suppressed leaf touches a cut by a unit.

## 2. No skipping a hidden leaf

At an active pin use the diameter scan at scale $D$ on the original $\mathcal H$. The sites at distance $>d$ are the block of mates and at most its two flanking unit sites, and distance $d$ can occur only at an immediate outside flank. At a pin $Y\in C\cup E$ use first $\bar{\mathcal H}$, where [Paths §2](../high-deficit-diameter-path-star-forests-2062/theorem.md) gives the same immediate-flank rule at scale one: the exposed cut row or column with its outer contacts, or one or two consecutive supports for $E$. Indeed the side tests at the latter pins use only the facing diameters and cuts at ordinary jumps, and the common pivot for a seam; the enclosing witnesses at scale one were proved in §1. No unit partner was suppressed.

We prove that the immediate-flank rule survives **reinserting every leaf**. When $m\ge3$ the extreme mates cannot both be at one from $Y$ by (S2); the second unit-circle intersection is farther than one from $U$. If neither extreme is at one, (S1) puts every intermediate distance strictly below $d$. Suppose then $YP=1$. We show
\[
                         YQ\ne d.                               \tag{S3}
\]
In fact this exclusion works for any site with $YP=1$ and $YQ=d$. Put $Y=(z,W)$ in the above coordinates. Subtracting the squares gives $z=\delta/(4a)>0$ and $W^2=1-(a+z)^2$. We have $W>0$, since otherwise
$YU^2\ge1+D^2-2a>D^2$ by projecting the unit ray from $P$ onto $PU$.

For $L=(s,-b)$ strictly intermediate,
\[
 YL^2-YQ^2
  =2(a-s)\left[z+\frac{(W-H)(a+s)}{2H+b}\right] .
\]
This is positive, since $zH>a(H-W)$. For $z\ge a$ that inequality is immediate. Otherwise put $r=z/a\in(0,1)$ and $x=2a$ so $\delta=rx^2$. Then
\[
\begin{split}
  W^2-H^2(1-r)^2
   &=-p+r(2+2p-x^2)-r^2(1+p)\\
   &\ge r\{(2-r)-x^2(2-2r+r^2)\}\\
   &\ge \frac{r^2(3-2r)}{1+r}>0 .
\end{split}
\]
The coefficient of $p$ is $-(1-r)^2$ and $p\le rx^2$, $x^2\le1-rx^2$. Thus $d<YL<1$ by (S1), impossible.

Consequently if $YP=1$ then $YQ<d$ at our inactive pin. After $P$ only the first intermediate leaf can be at $d$: it is strictly below one by (S1), so is at most $d$, and strict convexity between it and $Q$ puts all the remaining leaves strictly below $d$. Reflect for the other direction. This proves the full immediate-flank rule. In particular one cannot simply assume visibility at scale one for the inserted leaves.

Slot capacity is one in the **full** polygon: from an active center, unit rays to polygon vertices lie in its adjacent-ray cone by convexity. For an inactive partner the corresponding fact for the compressed polygon is as in Paths §2 (clipped support, central interval or terminal wing using the extreme mates). When the neighbor in a direction becomes an intermediate leaf, the center is an extreme mate $P$, the leaf is on the $Q$ side of $PU$, and the ray to that leaf makes angle $>\pi/3$ with $PU$ by the isosceles diameter triangle, while an inactive unit ray makes angle at most $\arccos(D/2)<\pi/3$. Intermediate leaves themselves have no inactive unit partners. Thus the cosine comparison on the cone still gives capacity one.

## 3. Polygon slots, including repeated steps

For clarity, take coordinates in the active cyclic scan, not in the compressed scan. Write the single steps as $X$ (row advance), $Y$ (column advance) and the ordinary step as $Z$ (both). At a turn $XY$ write the cells $(P,U),(Q,U),(Q,V)$, and the diagonal $PV$. A $YX$ turn is transposed. The two slots of that window are $Q\to P$ and $U\to V$. The first is the backward slot for step $X$; the second is the forward slot for step $Y$. All seam slots not assigned a turn in this manner are **outer**. Each is owned by a leaf: the backward slot on an $X$ not followed by $Y$ is at a row with only its entry in that step, and the forward slot when not preceded by $Y$ is at a row with only the entry before that step. Likewise for $Y$. A terminal leaf thus has one outer and one ordinary slot, and an intermediate leaf has two outer slots.

There is a convenient **augmented** scan on $\mathcal H$. List both directed copies of all diameters and all cuts with the same lift convention. Every polygon index appears, and disjoint listed edges cross; hence the same monotone staircase rule holds. Equivalently across an occupied jump insert the cut-cell list of Paths §2: a simultaneous step to the first cut, its increasing consecutive list with single and simultaneous steps, and a simultaneous step to the next diameter. Call the listed neighbors of a site its basic block (the mate block or the cut row/column). In either direction only the next vertex beyond the block can add a unit by §2; in particular at a cut site, a flanking unit could only be active. For an active site such a unit may also be a cut endpoint.

For a polygon pair not listed, orient it as $(x,y)$, $x<y<x+|\mathcal H|$, with the row at $x$ ending before the column at $y$ starts, as in 1964 §2: the blocks of scan entries are disjoint, and transposing with the cyclic shift interchanges their roles. Let $(x,j)$ be the last row entry and $(i,y)$ the first column entry. Then $x<i,\ j<y$. The scans outward from the two basic blocks towards the tested endpoints go forward from $j$ and backward from $i$ respectively, by polygon order. If the length is $\ge d$, the two positive step counts $y-j$ and $i-x$ are at most two; a two requires passing a unit and is impossible for a unit pair itself.

Set aside all pairs across the two closed lists of each ordinary jump (bounding active vertices included), counted on that jump. Thus ordinary legs and all pairs within these opposed lists are internal. The following checks at $d$ concern the remaining pairs.

* At $(i-x,y-j)=(1,1)$ the word is $Z$ or $XY$: the first step cannot be $Y$ and the last cannot be $X$. An augmented $Z$ is within one closed jump, as is an $XY$ consisting of cut steps. All other cases give exactly window diagonals (including $YX$ by the half-period flip); these are counted separately, with no slot. This also classifies all active units: two possible legs per ordinary jump and one possible diagonal per turn.
* For $(2,1)$ the word is $XXY$ or $XZ$. If the first $X$ were a cut step then both endpoints would belong to one closed jump, even if the final $Z$ reaches a bounding diameter. Therefore $x+1\to x$ is outer, with owner an intermediate or terminal leaf, respectively. The reverse passage requires the unit from $y$ to $x+1$ and supplies precisely this slot. Reverse and transpose for $(1,2)$.
* For $(2,2)$ both scans pass a unit and supply slots. In a noninternal pair both passed vertices are active. Indeed if $x+1$ is a cut site, its unit to $y$ outside the latter's basic block is an outer contact on its jump. But the predecessor of that cut site is still in its closed list, and $y$ is the opposite bounding vertex, giving an internal pair. Reflect for $j+1$. Neither of the two slots is outer: if $x+1\to x$ is outer then the first step is $X$ and the owner has just one mate, $j$, so cannot see $y$ at one two steps later. Similarly at the other end. An inward use always requires its own diagonal at one: for the backward slot $x+1\to x$ the first two steps must be $XY$ (the assigned turn); the opposite scan has passed $j+1$ at one from $x$, exactly its diagonal. Reflect for a forward slot. An ordinary slot paired with an inward one has the word $XYZ$ or its reverse transpose, with the ordinary owner a terminal leaf. Indeed after $XY$ the remaining displacement is $(1,1)$ and the only alternate word is $XYXY$, giving two inward slots.

In these rules the same directed slot cannot inadvertently count two different pairs by capacity. Each $E$-to-$\mathcal H$ pair at $d$ uses one slot by the rule of §2, from the adjacent active support outward on that flank. In particular when a cut target is counted this way, the slot goes toward that cut and its weight is zero under the [weight rule](theorem.md).
