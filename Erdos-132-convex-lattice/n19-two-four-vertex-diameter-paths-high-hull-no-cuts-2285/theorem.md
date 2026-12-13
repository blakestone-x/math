# Two four-vertex diameter paths, high hull and no unit cuts

**Theorem.** Suppose nineteen distinct planar sites have at
least ten strict hull vertices. Let their diameter graph consist
of two disjoint paths of **three edges each** and eleven isolates.
Suppose no pair of isolates realizes the second-largest length.
Then there are two distinct realized lengths occurring on at most
nineteen unordered pairs each.

Normalize the three largest distinct lengths as $D>1>d$, and put
$$
 m=\min_{X\ne Y}XY,\quad \sigma=D-1,\quad p=D^2-1,\quad
 \delta=1-d^2,\quad w=\sqrt{D^2-1/4}-\sqrt3/2.
$$
We give different arguments for $m<w$ and $m\ge w$. The strict
case uses a perimeter comparison and the weak case extends the
last-mask tests of the [disconnected octagon result 2242](../n19-h8-two-components-five-weak-profiles-2242/theorem.md).
In particular neither an isolate nor an auxiliary disk junction
will be presumed inside the active polygon. We need the no-cut
hypothesis even if a unit pair would lie on the hull.

## 1. The common data

Suppose otherwise. As the diameter occurs six times, every
other realized length must occur at least twenty times. By the
[order-nineteen reduction through 1016](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/notes/Fathom-proof-batch-2026-12-11-1016utc.md)
there are exactly nine lengths. Call a length below one *low*.
The seven low lengths followed by one have consecutive ratios
at most two by [1319](../rich-planar-distance-sharp-gap-1319/theorem.md).
Also $\delta<p$ by [2160](../all-high-deficit-diameter-forests-2160/theorem.md).

Write $A$ for the eight diameter endpoints (active vertices),
strictly exposed by their mates' diameter disks. Let $B$ consist
of isolates with a unit neighbor (support), and $I$ of those
without. Put $b=|B|=11-i$, $i=|I|$. All isolates are mutually
low and within one of every site, and every support is active.
Write $jk$ for an unordered pair of labels or its length.

Up to cyclic relabeling and reflection use the following lists,
with $0,\ldots,7$ in the cyclic order of the **active polygon**:
$$
\begin{array}{c|l}
\text{diameters}&03,04,15,16,26,37\\
\text{possible marks (active units)}&05,14,25,27,36,47\\
\text{ordinary sides}&01,23,45,67\\
\text{seams}&07,12,34,56 .
\end{array}
$$
Indeed disjoint diameters must cross by strict diagonal sums;
a mark noncrossing with a disjoint diameter needs both diagonals
diametral. The [checker](verify.py) tries all permutations into
the two path orders, verifies that every meeting pattern is
dihedral to this one, and obtains the mark list by the latter
test. In particular all active sides are low. Opposite ordinary
sides $WN,RS$ occur in that cyclic order, possibly reversed,
with $WR=NS=D$; their legs are $WS,NR$. Each seam joins two
neighbors of one common diameter mate (pivot).

Take the matching $04,15,26,37$. Measure its consecutive gaps
in projective direction space, a circle of length $\pi$ in
radians. The four directions are distinct by crossing. Each gap
is at least $2\tau$, and a cross-component gap at least $2\psi$,
where
$$
 \tau=\arccos((1+1/D)/2),\qquad\psi=\arccos(1/D).
$$
Indeed orient the two vectors at angle the gap: their sum has
norm $2D\cos(\text{gap}/2)$, at most $D+1$ after exchanging
heads since two more diameters would give a cycle, and at most
two across components. At least two gaps switch component.
Consequently
$$
           4\tau+4\psi\le\pi,\qquad D<1.12,\qquad
            g_{\max}\le\pi-4\tau-2\psi .                    \tag{1}
$$
The last bound omits one gap, leaving at least one switch and
two further gaps. The numerical guards in this note are checked
by rational arithmetic in the verifier.

Let $K$ be the intersection of the eight active unit disks.
All isolates are in $K$. The positive arcs occur in center
order by [2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
or 2242 §1: $K$ has interior by the strict midpoint of two
isolates and there are no pruned letters. In particular the
doubles (isolates with two supports) occupy a subset $J$ of
the sides, one junction per selected side; all others in $B$
have one support (singles). If $M$ is the set of marks,
$$
                20\le |M|+11-i+|J|.                         \tag{2}
$$

For every six-subset of the active letters take both directions
and all cyclic shifts. For a reading $B',P',K',F',Q',O'$ with
$B'F',P'Q',K'O'$ diameters, if $B'P',F'Q',P'K'$ all belong
to $J$, exclude $B'Q',P'F'$ from $M$. This is the **local**
claim of [1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md):
we have $D<6/5$, the palette above, all side lengths low,
and any ten isolates including the three actual doubles supply
ten mutually low sites within one of all six, with the required
exact support lists at the doubles. The test permits additional
diameters among the six letters.

Enumerate all side subsets $J$, all subsets $M$ of the remaining
possible marks, and all $i\ge0$ with (2) and $i+|J|\le11$.
There are 346 triples with $i=0$, 38 with $i=1$, and none with
$i\ge2$. These are only necessary data; we use no realization
assumption on the surviving abstract triples.

## 2. Strict gap: perimeter of the matched path

Suppose $m<w$. No active pair is minimum by
[2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md):
$D<5/4$ and there are no sibling leaves. Apply
[2221, mixed theorem (a)](../strict-gap-matched-seam-geometry-2221/mixed.md)
with two nontrivial components and $D<1.12<1.16$.
There are at most eight active-to-$B$ minimum pairs, forming
a matching. Minimum pairs within $B$ form $k\ge1$ paths,
counting isolated vertices, since their maximum degree is two
and no cycle has at most eleven vertices. The at most one site
in $I$ has at most three minimum neighbors. Thus
$$
             20\le\mu(m)\le 8+b-k+3i\le20 .
$$
Equality requires $i=1,\ b=10,\ k=1$, and all eight active
vertices matched at distance $m$ into $B$.

Write $P(S)$ for the perimeter of the convex hull of $S$.
For a unit direction $u$ let $h_S(u)=\max_{X\in S} X\cdot u$.
The matching gives $h_A(u)\le h_B(u)+m$ for every $u$, hence
$$
 P(A)\le P(B)+2\pi m\le 1+(9+2\pi)m.                          \tag{3}
$$
Indeed perimeter is the integral of width $h_S(u)+h_S(-u)$
over directions of angle zero through $\pi$; this follows
by projecting the polygon boundary, whose total variation
is twice that width, and integrating each projected edge.
The single minimum path in $B$ closes to a tour of length
at most $9m+1$ since isolates are mutually low. Its projected
variation is at least twice the width in every direction.
There is no assumption on the order of matched images.

In the other direction, if $\theta$ is the angular distance
to the nearest of the four projective directions in (1), the
width of $A$ is at least $D\cos\theta$. Integrating across
each gap $g$ using its two ends gives
$$
 P(A)\ge 2D\sum_g\sin(g/2)
       \ge \pi D(1-g_{\max}^2/24).
$$
Also $P(A)\ge2D$ using just one diameter. For $D\le1.05$
we have $m<w<.058$, so even $2D$ beats (3). In
$1.05\le D\le1.08$ use $g_{\max}<1.66,\ m<.093$;
in $1.08\le D<1.12$ use $g_{\max}<1.30,\ m<.137$.
In each row the integral lower bound strictly exceeds (3).

## 3. Weak gap: exterior gates for the local census

Suppose $m\ge w$. No seam can be selected, since its chord
$x<1$ gives a junction at distance
$\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}<w$ from its pivot on the
perpendicular bisector; the other intersection misses the
pivot disk. This also treats equality $m=w$. Thus $J$ uses
only ordinary sides and $|M|\ge5$. There are twelve triples
from §1 with this restriction (eleven mark/side masks, one
allowing two values of $i$). Every ordinary jump has a marked
leg. If $i=1$ all four ordinary sides are selected and every
vertex has an inactive unit witness.

We transfer the list tests of 2242 §3. Here the polygon is
only the active one. The following observation controls the
extra exterior vertices.

**Side observation.** If an isolate $X$ is on or beyond a
side $AB$ (the closed half-plane away from the polygon), then
$XA,XB<AB\le d$. For an ordinary side apply the exterior
comparison (1) in [1963](../matching-junction-locality-1963/theorem.md)
with the opposite ends as witnesses: their distances to
$A,B$ in matched order are $D$, both other distances and
their mutual separation are at most one, and $X$ lies in
their unit disks. For a seam put $A,B=(\mp x/2,0)$ and
the pivot at $(0,H)$, $H^2=D^2-x^2/4$. If $X=(a,b')$ with
$b'\le0$, then $a^2+(b')^2\le1-H^2<x^2/4$ by that disk.
This proves the assertion.

In particular any isolate having a unit support $W$ lies
strictly within the polygon angle at $W$, using both incident
sides. Viewed from an exterior isolate, the angular order of
the active letters is the polygon order with a break at its
insertion: adjoining the isolate retains all active vertices
strictly exposed by their mates, so inserts it between two
successive letters. The two ends of the broken side are
strictly below $d$ by the observation. At an isolate on the
polygon boundary, both ends of the side containing it are
likewise strictly below $d$.

Here are all the tests used in the count.

1. **Flanks.** At an active pin or a $B$ pin, the active
   targets at distance $d$ must immediately flank the block
   of high targets in active order. High means distance $D$
   or one. For a $B$ pin the high block consists of the
   supports; for an active pin the block is checked in the
   masks. This is the acute scan of
   [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md),
   as in 2242 §3: $D^2<1+d^2$ since $\delta<p$ and (1),
   so such targets are acute from the reference high ray.
   Every active vertex is visible at scale one in the full
   set. Indeed to witness $Z$ take a mate $P$. If $P$ has
   another mate $R$, set $l=1-1/D$, $F=(1-l)P+lR$.
   Then $FR=1,\ FZ^2=1+lRZ^2>1$, and at any other active
   center besides $P,R,Z$ the squared distance is at most
   $1-l+l^2D^2<1$ by the squared convex-combination identity.
   Also $FP=\sigma$. If no other mate, use $F=P$.
   In both cases all isolates are within one of $F$ by
   convexity. Interpolate to a strict midpoint of two
   isolates to obtain the radius-one witness. Thus an
   intervening active ray after the high block would force
   a later target strictly below $d$. The side observation
   justifies the cyclic reading also for exterior pins.
2. **Unit rows.** At each vertex $W$ order the unit partners
   from the successor ray toward the predecessor ray inside
   its polygon angle. In order they are the active unit at
   diameter distance from the predecessor, the double with
   the predecessor, singles, the double with the successor,
   and the active unit at diameter distance from the successor,
   omitting absent entries. The active positions are checked
   by the masks. Distances to the predecessor strictly decrease,
   to the successor strictly increase; this gives the stated
   order and uses the angle inclusion above. For a proposed
   $XY=d$ erase in any row containing $X$ the entries high
   to $Y$. Then $X$ must be first or last: remaining entries
   are within $d$ of $Y$, cutting the unit circle to a short
   arc, strict in its interior. If $Y$ is the predecessor,
   require first; if successor, last. Apply at both ends,
   including active ends.
3. **Junctions and interior isolates.** Each junction of
   $K$ (selected or virtual) is controlled by the common
   pivot at a seam and by both opposite ends at an ordinary
   gap. For every isolate $Y$ its distance to the junction
   is strictly less than the largest distance to a controller.
   At a seam this is immediate by height, since $Y$ lies in
   both endpoint disks and the pivot is strictly higher
   than the junction. At an ordinary side $WN$ take $WS=1$,
   reversing if necessary. The radial unit step toward $R$
   lies strictly in the disk at $N$ by convexity, but $S$
   is outside. The junction is on the intervening short
   arc about $W$: the other intersection across $WN$ misses
   the disk at $R$ (its squared distance exceeds
   $1+D^2-D\cdot WN>1$). This places it strictly between
   the radial step and $S$. Directions to $Y,S$ are acute
   to $WR$ since $RY,RS\le1$, so the open arc is strictly
   below the larger endpoint distance to $Y$ by the cosine
   law; extension of the radial step to $R$ does not decrease
   distance to $Y$ as $WY\le1$. This is the local proof
   of 2242 (3), independent of the junction's hull status.

   Consequently if two $B$ sites are at distance $d$ and one
   is a double, the other must have a support among its
   controllers. For a single, one of the bounding junctions
   of its supporting arc must be farther than $d$ from the
   other site by short-arc clipping. This junction must be
   unselected by absence of cuts, and one of its controllers
   must support the other site. Test both ways.
   Likewise if $i=1$ all of $B$ lies strictly within $d$ of
   the unsupported site, since all the controllers are
   within $d$. At most two active sites can be at $d$ from
   it: [1908](../golden-ratio-middle-contact-1908/theorem.md)
   as used in 2242 §3 would force a unit witness of a middle
   target to have a diameter to another target. Here
   $D/d<1.12/\sqrt{2-1.12^2}<(1+\sqrt5)/2$, and all active
   targets have actual inactive unit witnesses when $i=1$.

For each of the twelve triples, distribute $11-i-|J|$ singles
in every weak composition into eight unit rows. Within a row
use the angular order as the labeling of the singles. Apply
the three tests to all pairs not touching $I$, retaining a set
$C$. The verifier recovers the last-mask counts of 2242:
51,450 allocations have $|C|+2i<20$, and 30 have equality;
none exceed twenty. In the equality cases all candidates in
$C$ must occur. In each, one of the readings
$$
        (W,N,R,S;V)=(0,1,4,5;3),\quad(3,2,7,6;0)
$$
has both legs marked and both junctions selected and requires
a single $X$ at $W$ and a single $Y$ at $V$ with
$$
                         NX=XY=d .                            \tag{4}
$$

## 4. A radial margin even for exterior junctions

We exclude (4) without the base-ratio restriction of 2242 §4.
Write $x=WN$, $y=RS$, $F(t)=\sqrt{1-t^2/4}$. Use coordinates
$$
 W,N=(\mp x/2,0),\qquad R,S=(\pm y/2,F(x-y)).
$$
Indeed the interchanged distances to $W,N$ imply reflection,
then the marked legs give the height, and $xy=p$ by subtraction.
The two selected opposite junctions have respective heights
$F(x),F(x-y)-F(y)$ on the common bisector; the other two
intersections are excluded by the opposite endpoint disks
since $F(x-y),F(x),F(y)\ge\sqrt3/2$. These actual sites are
mutually low, hence
$$
 d\ \ge F(x)+F(y)-F(x-y)\ \ge 1-\frac{xy}{2\sqrt3},
 \qquad \delta\le p/\sqrt3 .
$$
For the second inequality integrate $-F'(t)\le t/(2\sqrt3)$
on $[0,\min(x,y)]$ and $[|x-y|,\max(x,y)]$.

Let $Z=W+(R-W)/D$. Since $YW,YR\le d$ by the sole support $V$,
the squared interpolation identity yields a quantitative slack:
$$
 YZ^2\le d^2-\sigma,\qquad YZ\le d-\sigma/2 .                 \tag{5}
$$
The junction $J_{WN}$ satisfies $YJ_{WN}<d$ by the controller
test. On the unit circle at $W$ measure angle from $WN$ into
the polygon angle; the distance to $N$ increases strictly.
This order applies to $X$ by the side observation and to the
selected $J_{WN}$ for the same reason. Hence $X$ is before
the junction, since $NX=d<1$. If $NZ\le d$, then $X$ is
on the arc from $Z$ to $J_{WN}$ and $YX<d$ follows by (5)
and short-arc clipping.

Otherwise $X$ precedes $Z$. By the triangle $WNR$ with $NR=1$,
$$
 0<NZ^2-NX^2=\delta-(p-\sigma x^2)/D
               \le p(1/\sqrt3-1/(D+1))<.107p ,
$$
using $x\le1$ and $D<1.12$. Positivity gives
$x^2>(D+1)(1-D/\sqrt3)>.8^2$. With $\theta_X,\theta_Z$
the two angles we have
$$
 0<\cos\theta_Z=\frac{x^2+p}{2Dx}<\cos\theta_X
      =\frac{x^2+\delta}{2x}<.6 .
$$
The final comparison uses $x/2\le1/2$ and
$\delta\le p/\sqrt3$. Throughout this interval the sine
is above $.8$. Thus
$$
 XZ\le\theta_Z-\theta_X
   \le\frac{NZ^2-NX^2}{2x(.8)}
   < .084p < \sigma/2 .
$$
This and (5) contradict (4) also in the reversed order.
No common-support point was required to be a nonvertex.
This exhausts the weak case and proves the theorem. $\square$

**Reproduction.** Run Python 3 with assertions enabled:
**python3 -IB verify.py**. Compare with [replay.txt](replay.txt).
The program independently computes the §1 masks and implements
the row and controller predicates of the public 2242 verifier
for its final diameter pattern only. The scalar guards use
$3.14<\pi<22/7$, $\sqrt3>1.732$ and the degree-six alternating
cosine lower bound at arguments below one. No floating-point
geometry or sampling is used.
