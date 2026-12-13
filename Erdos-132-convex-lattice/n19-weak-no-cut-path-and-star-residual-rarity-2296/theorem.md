# A long diameter tree and a star at order nineteen: weak gap without unit cuts

**Theorem.** Let nineteen distinct planar sites have largest
and second-largest distinct distances $D>1$ and one, and
minimum distance $m$. Suppose that, apart from isolates, the
diameter graph consists of two trees, one of graph diameter
$t\ge4$ edges and the other a star (including a single edge).
Suppose no two isolates are at unit distance, and
$$
                  m\ge\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Then at least two different distances each occur on at most
nineteen unordered pairs.

This treats the weak inequality including equality, with no
assumption on the number of hull vertices. It uses the
[three-junction reduction 2291, Theorem 2](../six-auxiliary-sites-three-diameter-full-legs-and-weak-no-cut-forests-2291/theorem.md).
The third-distance tests adapt
[2242 §3](../n19-h8-two-components-five-weak-profiles-2242/theorem.md);
we give the geometric justifications on the actual active
polygon here, including when isolates are exterior.

## 1. Reduction and masks

Suppose there is a counterexample. Call the diameter endpoints
active. The diameter graph is a forest so its diameter count
is below nineteen; all other lengths occur at least twenty
times. There are nine lengths as in 2291. Write $d$ for the
third-largest. By
[2160](../all-high-deficit-diameter-forests-2160/theorem.md)
we may assume $1-d^2<D^2-1$. We have $D\le2/\sqrt3$ by the
three induced diameters of 2291: projective gaps for the
terminal long-tree edges and one star edge are at least
$2\arccos(1/D)$ by exchanging heads. In particular
$$
                    D^2 < 1+d^2.                              \tag{1}
$$

By 2291 the first component is an unbranched $t$-edge path,
the second either an edge ($\varepsilon=0$) or a two-edge path
($\varepsilon=1$). There are $a=t+3+\varepsilon$ active sites.
Among them the unit pairs are exactly the $t-2$ chords over
three path edges and the four crossed legs at the two
simultaneous jumps. Indeed a change between consecutive
unlike single steps in an unbranched path has the vertices
three edges apart as its possible mark. All active sides
are shorter than one, hence at most $d$.

The active sites are in strictly convex position, exposed by
the diameter disks at their mates. Let $K$ be the intersection
of the unit disks at the active sites. Every isolate has a
unit support among the active sites. They all lie on the
boundary of $K$, in the cyclic order of the supporting arcs
(and along each arc), with singles in open arcs and doubles
occupying junctions. This follows from 2291 and
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md);
every active site has a positive arc and each junction has
exactly two tight centers. All pairs of isolates have length
at most $d$. By 2291 the $2+\varepsilon$ selected junctions
are at ordinary sides, as follows: any two of four when the
star is an edge; when it has two edges, both ordinary sides
at the leaves and one of the two at the pivot. Thus there
are $14-t-2\varepsilon$ singles, in particular
$t\le14-2\varepsilon$.

For clarity the verifier builds both possible orientations
directly from the diameter word. Label the long path in path
order $0,\ldots,t$. Start the oriented pairs at $(0,1)$ or
$(1,0)$ and replace the coordinate holding 0 by 2, then the
one holding 1 by 3 and so on, ending with the last edge.
The next pair is $(t+1,t+2)$ followed, just for
$\varepsilon=1$, by $(t+3,t+2)$; the following edge is
the **reversed** initial pair. Choosing the half-period as
in 2291 puts the star leaves in the first coordinate. The
two initial choices allow either first advance, also when
the star is an edge. The two transitions between components
are the simultaneous jumps: each gives two ordinary sides
from corresponding coordinates and two unit legs from
crossed coordinates. Concatenating the first-coordinate
and second-coordinate lists, omitting consecutive repeats
within each, gives active cyclic order, now renumbered
$0,\ldots,a-1$. Each nonordinary side is a seam with a
common diameter mate.

## 2. Geometry of the actual and virtual junctions

Two facts will be used for every side $WN$.

1. Any isolate on or beyond the side, in the closed half-plane
   away from the polygon, is strictly closer to $W$ and $N$
   than $WN$.
2. For every isolate $T$ the distance from $T$ to the junction
   of $W,N$ (whether selected or not) is strictly smaller
   than the largest distance from $T$ to its **controllers**:
   the common mate at a seam, or both ends of the opposite
   ordinary side at a simultaneous jump.

Write $x=WN$, $F(v)=\sqrt{1-v^2/4}$, $W,N=(\mp x/2,0)$,
with the polygon above. All points of $K$ have ordinate at
most $F(x)$. At a seam the pivot is at
$(0,\sqrt{D^2-x^2/4})$, above the junction $(0,F(x))$;
the other intersection is outside the pivot disk. This proves
the second assertion. A point of $K$ below or on the base
line has norm squared at most $1-D^2+x^2/4<x^2/4$ by the
pivot disk, proving the first.

At an ordinary side, let $y$ be the length of the opposite
side. Its two ends are $(\pm y/2,h)$ with $h=F(x-y)$:
the distances $D,1$ to the base ends are interchanged, so
there is reflection in the perpendicular bisector and the
two unit legs join corresponding left and right ends.
The lower intersection at ordinate $-F(x)$ is outside the
opposite disks, so the junction is $(0,F(x))$.
For $T=(u,v)\in K$ the average of its squared distances to
the two opposite ends is
$$
                 u^2+(v-h)^2+y^2/4\le1 .
$$
For $v\le0$ this gives
$u^2+v^2\le 1-h^2-y^2/4=(x^2-2xy)/4<x^2/4$, as needed.
In general $h-F(y)\le v\le F(x)$. Subtracting the squared
distance to the junction from that average gives an affine
function of $v$. Its two endpoint values are
$$
       1-(F(x)+F(y)-h)^2,\qquad y^2/4+(h-F(x))^2 .
$$
Both are positive since $h\ge\min(F(x),F(y))$ and
$0<F(x)+F(y)-h<1$. This proves both assertions without a
base-ratio or hull restriction.

## 3. Necessary tests for a pair at $d$

Call distances $1,D$ high. We describe all pairs retained
as candidates; necessary tests are applied even if other
candidates would fail to coexist.

**Active targets.** From any pin an active target at $d$
must immediately flank the high active targets in cyclic
order. The latter form a block: for isolates this consists
of the one or two supports, and for active pins this is
checked in every mask.

To justify the scan, every active site $Z$ is visible at
scale one in the whole set, meaning some closed disk of
radius at most one covers every site with $Z$ on its circle.
Indeed choose a mate $P$ of $Z$. If it has no other mate
put $G=P$. Otherwise write $R$ for its only other mate
and put $l=1-1/D$, $G=(1-l)P+lR$. Then
$GR=1$, $GP=D-1$, $GZ^2=1+lRZ^2>1$. For every other
active site $V$ outside $P,R,Z$ we have
$GV^2\le1-l+l^2D^2<1$ by squared interpolation and
$D(D-1)<1$. In both choices $GZ>1$, every other active
site is within one of $G$, and all isolates are within
one by convexity. A midpoint of two isolates is strictly
within one of every site. Interpolation from $G$ to that
midpoint gives the claimed witness.

Apply the [acute scan of 1899](../exposed-targets-pinned-distance-degree-1899/theorem.md)
from a diameter at an active pin and from a unit support at
an isolate. By (1) any active $d$ target is in the acute
sector; the reference ray cannot itself contain such a
target by strict exposure. An intervening active ray after
leaving the high block has length at most $d$ and forces
the later distance strictly smaller. The angular scan agrees
with the polygon order for interior pins. For a pin on an
active side the two ends of that side are strictly below
$d$ by §2, and the other rays follow the polygon order.
Adjoining an exterior pin preserves strict exposure of every
active vertex, so inserts the pin between consecutive
vertices, with the ray order broken only at that side.
Both ends there are again strictly below $d$ by §2. For an
active pin the polygon angle itself gives the order.
This proves the test, used both ways on active pairs.

**Isolate pairs.** Assign to a double the controllers of
its side. Assign to a single the union of controllers of
the **unselected** junctions at the ends of its supporting
arc. A pair of isolates at $d$ requires each to have a unit
support among the controllers assigned to the other.
For a double this is §2. For a single at least one of the
two bounding junctions must be farther than $d$ from the
partner: a disk of radius $d<1$ containing both ends cuts
the unit circle in a short arc and contains the open short
arc strictly. That farther junction is unselected, since
all actual isolate distances are at most $d$. Now use §2
there as well.

**Unit rows.** Order all unit partners at an active center
from the successor ray toward the predecessor ray inside
the polygon angle. The isolates with this support are
strictly within the angle by §2 applied to its incident
sides. The list is, omitting missing entries:

* the active unit at diameter distance from the predecessor;
* the selected junction with the predecessor;
* singles at the center, in arc order;
* the selected junction with the successor;
* the active unit at diameter distance from the successor.

The first and last positions exhaust the active units,
with at most one each, checked in the masks. Distance to
the predecessor decreases strictly along this angular order
and distance to the successor increases strictly, proving
the list. The arc direction agrees with traversal of
$\partial K$ in center order.

For a proposed $XY=d$, in every row containing $X$, erase
entries high to $Y$. Among those remaining, $X$ must be
first or last: all remaining entries lie in the radius-$d$
disk about $Y$, with strict inclusion in the open short arc
between any two. If $Y$ is the predecessor require first;
if the successor require last, by the strict monotonicities.
Apply also with $X,Y$ interchanged. These tests include
occurrences of active sites in other active unit rows.

## 4. Census

Run Python 3 with assertions:
**python3 -IB verify.py**. Compare with [replay.txt](replay.txt).
The [verifier](verify.py) uses no external data. For both
orientations of every §1 path pair, take every permitted
set of selected sides, then every weak composition of the
single count among the $a$ centers, labeling singles by
their order within each row. The number of allocations for
each orientation is
$$
             (6-4\varepsilon)\binom{16-\varepsilon}{a-1}.
$$
These labels, inserting a selected junction after the
singles of its departing arc, give all isolates in cyclic
order on the strictly convex body $K$.

Let $C$ be the set of pairs passing §3. All actual pairs
at $d$ belong to $C$. Out of 795088 allocations, 795048
have $|C|<20$. The other forty have $|C|=20$: only the edge
case $\varepsilon=0$, with sixteen in each orientation at
$t=5$ and four in each orientation at $t=6$. Each of these
sets contains two disjoint noncrossing isolate chords.
Indeed in the assigned isolate order, for two disjoint
pairs $(a',b'),(c',d')$ sorted within each pair and with
$a'<c'$, the test is $b'<c'$ or $d'<b'$.

If twenty pairs at $d$ occur, every candidate in such a
set must occur. But the crossing diagonals on the four
isolates then have sum strictly above $2d$ by strict
convexity, impossible since isolates are mutually within
$d$. This exhausts the cases. $\square$
