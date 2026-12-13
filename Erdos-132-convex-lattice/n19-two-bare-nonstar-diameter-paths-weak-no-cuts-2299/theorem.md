# Two bare nonstar diameter paths at order nineteen, weak gap without unit cuts

**Theorem.** Let nineteen distinct planar points have diameter
graph consisting of two paths with $t,r$ edges and any isolates,
where $t\ge r\ge3$ and $a=t+r+2\ge9$. Normalize the two
largest lengths as $D>1$ and one. Suppose no two isolates
are at unit distance and the smallest distance $m$ satisfies
$$
                 m\ge w:=\sqrt{D^2-1/4}-\sqrt3/2.
$$
Then two different distances each occur on at most nineteen
unordered pairs.

Both paths are literal: no extra leaves, and no restriction
on the number of hull vertices. We adapt the local tests in
[2242 §3](../n19-h8-two-components-five-weak-profiles-2242/theorem.md)
with an exterior-sided scan, a radial margin not requiring
the active polygon to contain the isolates, and a double-flank
obstruction. We do not infer rarity in the presence of cuts.

## 1. Actual data and bounds

Suppose otherwise. The diameter is rare, so every other
distance has multiplicity at least twenty. There are at
least three lengths by the low seam chords proved below. Write $d$ for the third, $\delta=1-d^2$, $p=D^2-1$,
$\sigma=D-1$. By
[2160](../all-high-deficit-diameter-forests-2160/theorem.md)
we can take $\delta<p$.

Call diameter endpoints active. The two terminal edges on
each path give four disjoint diameters. In projective direction
space, of length $\pi$, the consecutive gaps are at least
$2\tau$, and at least $2\psi$ for a change of component, where
$$
           \tau=\arccos((1+1/D)/2),\qquad \psi=\arccos(1/D).
$$
Indeed the norm of the sum of the two vectors oriented at
gap $g$ is $2D\cos(g/2)$; exchange heads to bound it by
$D+1$ (two further diameters would make a cycle), or two
between components. Directions are distinct since disjoint
diameters must cross by strict diagonal sums. At least two
gaps change component. Hence
$$
            4\tau+4\psi\le\pi,\qquad D<1.12,\qquad
            D^2<2d^2<1+d^2 .                                  \tag{1}
$$
For the scale bound, at $D=1.12$ the two angles are above
$.328,.465$ respectively by the rational cosine guards
in the verifier.

Use the diameter list and active mark rule of
[1867](../second-distance-occupancy-defect-1867/theorem.md)
or [1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md).
There are two simultaneous jumps per half-period, separating
the two components, and only alternating single steps
inside each path (no intermediate mates). The four ordinary
sides are the pairs advancing in the same coordinate at a
simultaneous jump; the two such sides in one jump are opposite.
All other sides, called seams, join two mates of a common
pivot. The active unit pairs, or marks, are among the
$t-2+r-2$ three-step chords, one per change of single-step type,
and four crossed legs, two per simultaneous jump. Thus
the mark count $e$ is at most $a-2$. In particular
all cross-component marks form a matching: each terminal
edge occurs in just one simultaneous jump and the two
terminal edges of either path are disjoint. All ordinary
sides are low (below one), as they are not crossed legs.
At a seam the two ends are on the same side of a diameter
of the other component, by crossing with both spokes.
A unit or larger seam would force the diagonals against
that diameter to have sum greater than two, impossible
across components. This proves the promised low lengths.

Let $K$ be the intersection of the active unit disks.
It has interior by the center of the active bounding box,
within $D/\sqrt2<1$ of all centers. By
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
all active circles have positive arcs in polygon order,
with precisely two tight constraints at each junction.
Isolates lie in $K$. Denote those in its interior by $I$,
the others by $E$. An $E$ site has one active unit support
(a single) or two (a double at a selected junction).
At a seam of length $x<1$ the intersection on the pivot's
side has distance
$\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}<w$ from it by monotonicity;
the other intersection is farther than one. Thus the
selected sides form a subset $J$ of the four ordinary
ones, including at $m=w$. With $i=|I|$, $j=|J|$,
$$
             20\le e+19-a-i+j,\qquad j\ge3+i+(a-2-e).
$$
Therefore either $j=3$, all marks present and $i=0$, or
$j=4$ with at most one missing mark and $i=0$, or
$j=4$ with all marks and $i=1$. In particular $a\le16$
and each jump has a marked leg.

## 2. Necessary third-length tests

Write $W,N$ for successive active centers. At an ordinary
side use opposite ends $R,S$ in cyclic order $W,N,\ldots,R,S$
with $WR=NS=D$. At a seam write $P$ for its pivot.
Every isolate on the outer closed side of the line $WN$
has both distances to $W,N$ strictly below $WN\le d$.
For ordinary sides this is exactly the local comparison (1)
of [1963](../matching-junction-locality-1963/theorem.md):
$R,S$ are on the same inner side, $NR,WS,RS\le1$, and the
isolate lies in both their unit disks. For a seam, put $W,N$
at $(\mp x/2,0)$ and $P$ at $(0,\sqrt{D^2-x^2/4})$.
An isolate on or below the axis has squared norm at most
$1-D^2+x^2/4<x^2/4$ by the pivot disk.

**Active targets.** A target at $d$ in the active polygon
from a pin in the polygon's vertex set or in $E$ must
immediately flank the pin's high active targets (at $D$ or
one). These form a block, checked on all active masks and
automatic for $E$. For the scan, every active $Z$ is
visible at scale one in the whole set: choose a mate $P$
as witness candidate $G$ if it has no other mate; otherwise
with $R$ its other mate put $G=(1-l)P+lR$, $l=1-1/D$.
In the second case $GR=1,\ GP=\sigma,\ GZ^2=1+lRZ^2>1$,
and every other active center $V$ outside $P,R,Z$ has
$GV^2\le1-l+l^2D^2<1$ by squared interpolation. In both
cases $GZ>1$ and all other sites are within one of $G$,
including isolates by convexity. Interpolate to a midpoint
of two isolates, strictly within one of all sites, to give
a covering disk with $Z$ on its unit circle.

Use the [acute scan of 1899](../exposed-targets-pinned-distance-degree-1899/theorem.md)
from a diameter or from a unit support at an $E$ pin.
By (1) the $d$ targets lie in the acute sector, not on
the reference ray by strict exposure. An intervening
active site after leaving the high block has distance at
most $d$ and forces all later targets on that side of the
sector strictly closer. Angular order agrees with polygon
order at an active vertex or an interior pin. An exterior
pin inserts in the polygon between successive centers,
because the active sites remain strictly exposed by their
diameter disks. The two ends at that break are strictly
below $d$ by the outer-side comparison, as are the ends
of a side containing a boundary pin. This proves the
cyclic flank rule even there. For active pairs use both
directions.

**Unit partners.** At each active vertex list its unit
partners from the successor ray toward the predecessor ray
in the polygon angle. Isolate partners are strictly inside
this angle by the two incident outer-side comparisons.
Distance to the predecessor decreases strictly, to the
successor increases strictly. Thus the list consists of
the active unit at diameter distance from the predecessor,
the selected junction with the predecessor, singles in
arc order, the selected junction with the successor, and
the active unit at diameter distance from the successor,
omitting absent entries. The two stated active positions,
each with at most one site, exhaust the active partners
as checked on every mask. For a proposed pair $XY=d$,
in every row containing $X$ erase entries high to $Y$.
Then $X$ must be first or last among those remaining:
the radius-$d$ disk about $Y$ clips the unit circle in
a short arc, strict in its interior. If $Y$ is the
predecessor require first, if the successor require last.
Apply also at $Y$, including occurrences of active ends.

**Isolate pairs.** Assign the pivot as controller of a seam
and the opposite ends as controllers of an ordinary side.
For every isolate $Y$ and junction $J_0$ (actual or virtual)
we have
$$
              YJ_0<\max\{YT:T\text{ a controller}\}.            \tag{2}
$$
At a seam the ordinate of $Y$ in the frame above is at
most that of the junction, strictly below the pivot.
For an ordinary side reverse the reading if needed so
$WS=1$. The radial unit step from $W$ toward $R$ is
strictly in the disk at $N$ by convexity, while $S$ is
outside. Thus the intervening arc about $W$ contains a
unit intersection with $N$. This is the junction: the rays
toward $N,R,S$ occur in that order inside the polygon
angle, so the intersection is on the inner side of $WN$.
The other one has squared distance to $R$ at least
$1+D^2-D\cdot WN>1$ by projection. Both $Y,S$ have rays
at $W$ acute to $WR$ since $RY,RS\le1$. The cosine law
puts the interior arc point strictly below the larger of
the two endpoint distances to $Y$. Extending the radial
step to $R$ cannot decrease distance to $Y$, as $WY\le1$.
This gives (2) in either orientation.

For a double, use the controllers of its junction. For a
single, use the union of controllers of **unselected**
ends of its arc. An $E$ pair at $d$ requires each to have
a support among the other's controllers. For a double
this follows by (2). For a single, one bounding junction
must be farther than $d$ from its partner by short-arc
clipping; this end is necessarily unselected, and (2)
applies. The same proof puts every $E$ site strictly
within $d$ of a site in $I$.

If $i=1$, its one site has at most two active $d$ targets.
Here we use the local proof through the cap in
[2169](../no-active-third-distance-mark-2169/theorem.md),
not its global three-component hypothesis. Indeed by (1)
and $\delta<p$, a middle active target among three would
give a triangle $U,X,Z$ with $UX=D,\ UZ=1,\ XZ\in\{D,1\}$
and every diameter has some end at diameter distance from
one of the three. If all three are in the same component
the other component contradicts this property. Otherwise
$Z$ lies in the other component, so $XZ=1$ and two
cross-component marks meet at $Z$, contrary to §1.
Hence all pairs touching $I$ cost at most $2i$.

## 3. Two simultaneous obstructions

**Radial conflict.** Suppose an ordinary jump has both
legs marked and both junctions selected. Orient it as
$W,N,\ldots,R,S$ as above, allowing either sense. If a
single $X$ at $W$ and any $E$ site $Y$ with no support
among $W,R,S$ satisfy $NX=d$, then $XY<d$.

In fact, put $x=WN$, $y=RS$, $F(v)=\sqrt{1-v^2/4}$.
In the frame $W,N=(\mp x/2,0)$, the other two ends are
$R,S=(\pm y/2,F(x-y))$ by reflection, and $xy=p$ by
subtraction of squares. The two junctions have ordinates
$F(x)$ and $F(x-y)-F(y)$ on the common bisector, the
other choices being outside the opposite disks. Since no
unit cuts are allowed,
$$
    d\ge F(x)+F(y)-F(x-y)\ge1-p/(2\sqrt3),
    \qquad \delta\le p/\sqrt3 .
$$
The lower bound integrates $-F'(v)\le v/(2\sqrt3)$ on
$[0,\min(x,y)]$ and $[|x-y|,\max(x,y)]$.

For $Z=W+(R-W)/D$ squared interpolation gives
$YZ^2\le d^2-\sigma$, hence $YZ\le d-\sigma/2$.
Also $YJ_{WN}<d$ by (2). Measure angle from $WN$ toward
the polygon interior; $NZ$ is the distance for the radial
point and distance to $N$ increases strictly along the unit
circle in this angle. Both $X$ and the selected junction
are there by the outer-side observation. If $NZ\le d$,
$X$ lies on the short arc from $Z$ to the junction and the
claim follows. Otherwise, using $NR=1$,
$$
 0<NZ^2-NX^2=\delta-(p-\sigma x^2)/D
   \le p(1/\sqrt3-1/(D+1))<.107p .
$$
Positivity forces $x^2>(D+1)(1-D/\sqrt3)>.8^2$. For the
two angles $\theta_X,\theta_Z$ we then have
$$
 0<\cos\theta_Z=(x^2+p)/(2Dx)<
 \cos\theta_X=(x^2+\delta)/(2x)<.6 .
$$
So the sine is above $.8$ on that interval and
$XZ\le\theta_Z-\theta_X<.107p/(2\cdot .8^2)<.084p<\sigma/2$.
This also proves $XY<d$ in the reversed radial order.

**Double-flank conflict.** Consider six consecutive path
vertices $P_0,\ldots,P_5$ with $P_0P_3=P_1P_4=P_2P_5=1$.
Let $X,Y$ be singles at $P_2,P_3$, respectively. The five
simultaneous equalities
$$
             XP_0=XP_4=YP_1=YP_5=XY=d                           \tag{3}
$$
are impossible.

Indeed the four successive pivot angles are positive and
below $\pi/3$ by the low seam chords. For consecutive angles
$u,v$ the three-edge squared chord equals $D^2-\Phi(u,v)$,
where
$$
             \Phi(u,v)=8D^2\sin(u/2)\sin(v/2)\cos((u+v)/2).
$$
This is the signed-turn formula of
[2247 §3](../near-third-rank-forest-rigidity-2247/theorem.md):
alternately reverse the edge vectors; the turns have a
constant sign by crossing of the outer edges of each
three-edge chain. The formula needs no good-row or gap
assumption. It increases strictly in each variable by
$\cos(u+v/2)>0$ and its reflected inequality. Thus the
four angles are $\alpha,\beta,\alpha,\beta$, since all
three values of $\Phi$ are $p$.

Set $x=2D\sin(\alpha/2)$, $y=2D\sin(\beta/2)$,
$g=(\alpha+\beta)/2$. The chords from $P_2$ to $P_0,P_4$
both have length $x$ and include angle $\pi-2g$:
the two directed two-step displacements have equal length
and the latter is the former rotated through
$\pm(\alpha+\beta)$ by the signed turns. The same holds
at $P_3$ with length $y$. Hence (3) forces $X,Y$ to lie
on the internal angle bisectors, the other ray giving
distance above one. In particular
$$
             d^2=1+x^2-2x\sin g=1+y^2-2y\sin g.
$$
The root $x+y=2\sin g$ is impossible since
$4D\sin(g/2)\cos((\alpha-\beta)/4)>4\sin(g/2)\cos(g/2)$.
So $x=y$ and $\alpha=\beta$.

Write $c=\cos(\alpha/2)>\sqrt3/2$. The equal-turn chain
lies on one circle with successive central step
$\pm(\pi-\alpha)$: start a circle of radius $D/(2c)$
through the first edge with that step and iterate the
same signed change of direction. The unit three-step
chord gives $D(4c^2-3)=1$. The two bisectors run toward
the common center by symmetry of the two-step neighbors.
Taking the inward unit steps thus gives $XY=2c-D>0$
since $D<1.12$. But
$$
 d^2-(2c-D)^2=
 \frac{4(1-c)(2c+1)(2c^2-1)}{4c^2-3}>0,
$$
by substitution. This proves the conflict.

## 4. Exhaustion

Run Python 3 with assertions enabled:
**python3 -IB verify.py**. Compare with [replay.txt](replay.txt).
The [verifier](verify.py) labels each path consecutively.
Fix the first changing coordinate on the shorter path by
choosing the half-period (the flip exchanges coordinates),
and use either choice on the longer path. Start it at edge
$(0,1)$ or $(1,0)$ and replace the coordinate holding 0 by
2, then the one holding 1 by 3, and so on. The shorter
path starts at $(t+1,t+2)$ and advances likewise. From its
last edge return to the **reversed** initial pair of the
long path. Concatenating the two coordinate lists with
consecutive repeats suppressed within each yields active
cyclic order, relabeled $0,\ldots,a-1$. The simultaneous
jumps specify the ordinary sides and their controllers.

Since $j\ge3$ we use all $4\le t\le11$,
$3\le r\le\min(t,14-t)$, the cases of §1 and every weak
composition of $19-a-i-j$ singles among the active centers.
Order singles on each open arc, followed by the departing
selected junction when present. Their order labels all
supported isolates. For each orientation and feasible
mark/selection/$i$ mask the allocation count is checked
against $\binom{18-i-j}{a-1}$.

Let $C$ be the set of pairs on active and supported sites
passing §2. The upper charge $|C|+2i$ is below twenty except
in 196 of the 426604 allocations: 180 have charge twenty and
sixteen have charge twenty-one. Each radial conflict is a
pair of candidates that cannot both hold. To reach twenty,
the omitted candidates must meet every conflict within a
budget $|C|+2i-20$. The recursive test branches on either
member of one unmet conflict and decreases the budget by
one. This eliminates 180 allocations, including all those
of charge twenty-one.

The sixteen remaining allocations all have $t=6,r=3$ and
charge twenty, so every candidate is forced. For each one,
the verifier finds six consecutive path vertices with the
three marked chords and singles giving all five candidates
in (3). The replay lists the six vertices in path order
followed by $X,Y$ for every such window, using the cyclic
relabeling and the isolate labels just described. The
double-flank conflict eliminates them all. $\square$
