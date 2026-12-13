# A graph-diameter-four tree on six vertices and a separate edge, with cuts: the weak gap

**Theorem.** Let nineteen distinct planar sites have at least eleven
strict hull vertices. Suppose their diameter graph, apart from isolates,
is a tree on six vertices of graph diameter four (four edges), together
with a single disjoint edge. Normalize the second largest distinct
length to one, and assume a unit pair of diameter isolates exists.
Let $D$ be the diameter, $d$ the third largest length, and $m$ the
minimum. Suppose
$$
               m\ge w:=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Then two distinct lengths occur on at most nineteen unordered pairs
each. In fact, if the unit length occurs at least twenty times,
it occurs exactly twenty times and $d$ occurs at most nineteen times.

This covers both locations of the extra leaf on a five-vertex
longest path, including both end orientations and equality $m=w$.
We count the original pairs; the upper bound on third-rank pairs
uses two signed junction comparisons and a finite enumeration of
candidate incidences. There is no claim here for a different order,
a different diameter graph, the strict gap, or the absence of cuts.

## 1. Unit pairs on the original set

The eight diameter endpoints are called active. The diameter has
multiplicity six. A **cut** is a unit pair between inactives. Of the
eleven inactives let $C$ be the cut endpoints, $E$ the sites with
a unit neighbor but not on a cut, and $I$ the unsupported sites.
Write $c=|C|$, $i=|I|$. Every inactive site is within one of all
sites. Use **low** for distances below one (all at most $d$), and
**high** for the others. Low lengths exist since eleven points
cannot be mutually equidistant in the plane.

Use the original cut and mark rules of
[1960 §§1–2](../unit-cut-diameter-component-ledger-1960/theorem.md)
and the intermediate-mate description in
[1964 §1](../diameter-matching-support-budget-1964/theorem.md).
The actives and cut endpoints are strictly exposed by the diameter
and unit disks at their partners. Each cut crosses every diameter
and every disjoint unit pair.

There is one fan of three diameter mates. Its strict middle mate
is a leaf; label that leaf $0$. Omitting it in the **order only**
leaves the path $1,2,3,4,5$ in path order and the edge $67$.
Indeed if the extra leaf of a longest path attaches at the middle,
its two nonleaf neighbors must remain extreme; at a near-end pivot
the two leaves can exchange roles. Let $r\in\{2,3,4\}$ be the
diameter mate of $0$. Two consecutive digits name a pair.

In cyclic order the seven retained actives read
$$
                          1,3,5,6,2,4,7.
$$
The path splits into the two chains on the sides of $67$ since
all its diameters cross $67$. In the coordinatewise order of
diameters their path run alternates the moving index; orient the
order and label $6,7$ to obtain the run $12,32,34,54$, followed
by $67$, then $21$ at the half-period flip. Restoring the
intermediate mate inserts $0$ just before $r+1$ in the polygon
and the pair $0r$ between $(r-1)r$ and $(r+1)r$ in this run,
with its coordinates oriented as its neighbors.

The paired gaps of the two simultaneous jumps are $(62,71)$
and $(56,47)$. By reversing the path and polygon, interchanging
$6,7$ if necessary, take the first jump occupied. Let $q=1,2$
count occupied jumps and $g\ge q$ be the number of cut components.
There are $c-g$ cuts and at most $4q$ arms (pairs from $C$ to
actives). Each unoccupied jump allows two active unit pairs,
its crossed legs. In addition there are only the two switch
slots from consecutive unlike single steps. On the original
list these are
$$
\begin{array}{c|ccc}
 r&2&3&4\\ \hline
 \text{switches}&04,25&10,05&14,20 .
\end{array}
$$
Thus at most $6-2q$ active unit pairs are available. All sides
of the original and the retained active polygons are low.

Let $K$ be the intersection of the eight active unit disks.
Their intersection has interior by taking the midpoint of two
inactives. By [2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
exactly the seven retained circles supply positive arcs, and
there is no triple contact. Their order is the retained cyclic
order: at a point $Z$ tight for center $W$, the reversed normal
$W-Z$ strictly exposes $W$ among all centers by the other disk
inequalities. Each $E$ site is a single on an open arc or a
double at a junction of consecutive arcs. There is only one
junction per consecutive pair.

The three seam junctions $S_2,S_3,S_4$ correspond respectively
to pairs $13,24,35$ with the indicated common diameter pivots.
In coordinates with seam ends $(\pm z/2,0)$, $0<z<1$, and
$h_t=\sqrt{t^2-z^2/4}$, the pivot is $P=(0,h_D)$ and the
junction is $S_P=(0,h_1)$: the other intersection violates
the disk at $P$. Thus
$$
       PS_P=h_D-h_1<w,\qquad TS_P<TP\le1
                         \quad(T\ \text{inactive}).             \tag{1}
$$
The offset increases strictly in $z$ by rationalization and reaches
$w$ at one. Every inactive has height at most $h_1$ in the two
unit disks. No seam junction is a site, even at equality in the
hypothesis. A double in $E$ cannot use an occupied gap, since
its two unit edges must both cross the cut there. Consequently
the number $j$ of doubles is at most $4-2q$.

Suppose the unit multiplicity is at least twenty. Then
$$
      20\le(6-2q)+4q+c-g+(11-c-i)+j\le21-q-i.
$$
Every bound is tight: $q=g=1$, $i=0$, $j=2$, both switches and
the legs $46,57$ are unit, and both ordinary doubles $J_{56},J_{47}$
are present. The strict polygon $H$ of actives and cut sites is
$$
          1,3,5,6,\ X,\ 2,4,7,\ Y
          \quad\text{with }0\text{ inserted just before }r+1 .
$$
Here $X,Y$ are nonempty forward lists, $f,e$ subscripts denoting
first and last. All four arms
$$
                         6Y_f,\quad 2Y_e,\quad 7X_f,\quad 1X_e
$$
are present; this includes singleton lists in both roles.
Cut cells from first-first to last-last are coordinatewise
ordered by crossing. Since every index occurs and $c-1$ cells
are used, each of the $c-2$ steps increases just one coordinate
by one. In particular successive cut sites on either list share
a cut partner. The $9-c$ singles give $2\le c\le9$.

## 2. Scales and the vacant jump

Write $p=D^2-1$, $\sigma=D-1$, $\delta=1-d^2$.
The three diameters $12,45,67$ induce no other diameter.
For any two forming a gap $\theta$ between their line directions
modulo $\pi$, exchange heads of the oriented vectors at that
angle: the sum is unchanged, so $2D\cos(\theta/2)\le2$.
Summing the three gaps gives $D\le2/\sqrt3$. All four cross
lengths of $12,67$ are low, so the midpoint identity gives
$2D^2\le4d^2$. In particular
$$
                         D^2<1+d^2.                            \tag{2}
$$

We give the precise use of the equal-diagonal argument of
[2290 §4](../n19-two-four-vertex-diameter-paths-high-hull-weak-with-cuts-2290/theorem.md).
Consider a cyclically ordered quadruple with diagonals $D$,
two opposite sides both of length $t\in\{1,d\}$, and the other
two sides (bases) of low lengths $x,y$. Suppose both bases have
actual inactive unit junctions at separation $l$. With base $x$
horizontal at $(\pm x/2,0)$, squared-distance subtraction gives
the opposite vertices horizontal offsets $\pm(D^2-t^2)/(2x)$
and equal heights. Thus, writing $F(z)=\sqrt{1-z^2/4}$,
$$
             xy=D^2-t^2,\qquad H_0=\sqrt{t^2-(x-y)^2/4},
             \qquad l=F(x)+F(y)-H_0 .
$$
Indeed $1\ge H_0>1/2$ by (2) and $d\ge D/\sqrt2$, so each
junction must face inward or violate an opposite disk, and
$F(x)+F(y)>1$. Substitution gives
$$
       (1-t^2)+(1-l^2)=xy/2-2(F(x)-l)(F(y)-l).                 \tag{3}
$$

Apply this to $5,6,4,7$ with $t=1$, $x=56$, $y=47$ and
$l=J_{56}J_{47}\le d$. Here $xy=p$ and
$$
      F(x)-l=H_0-F(y)=\frac{x(2y-x)}{4(H_0+F(y))}
$$
and similarly after exchange. Both denominator sums exceed
$\sqrt3$ and $|2y-x|,|2x-y|<2$. Hence
$$
               \delta\le 1-l^2<2p/3,\qquad d>2-D,              \tag{4}
$$
the last since $D<7/5$. If $c=2$ the two cut endpoints are the
actual junctions at bases $62,71$ at separation $l=1$. If both
$16,27$ tied at $d$, the quadruple $6,2,7,1$ would have $t=d$
and $xy=p+\delta$. By $1-F(z)<z^2/6$ for $0<z<1$, (3) gives
$\delta>4(p+\delta)/9$, contradicting (4). Thus
$$
                  c=2\ \Longrightarrow\
                  \text{not both }16,27\text{ can tie at }d . \tag{5}
$$

## 3. Polygon targets and the ordered unit lists

These are local versions of the tests in
[2276 §§1–2](../n19-five-vertex-diameter-path-and-edge-with-cuts-2276/no-seam.md)
and [2290 §2](../n19-two-four-vertex-diameter-paths-high-hull-weak-with-cuts-2290/theorem.md).
The intermediate leaf $0$ stays in $H$, but we must allow it to be
**skipped** in certain scans.

Each $H$ vertex is visible at scale $D$, meaning exposed by a
disk of radius at most $D$ containing the whole set and tight at
that vertex. Use its mate or cut partner. All **except possibly
$0$** are visible at scale one:

* For cut sites use a cut partner. For $6,7$ take the unit step
  toward their mate; it covers both ends since $D<2$, and all
  other sites by convexity since both ends are within one of them.
* Each of $1,\ldots,5$ is on a retained seam. Its geometric junction
  covers the actives by membership in $K$ and every inactive by (1).

Every side of $H$ is low. If a point of $E$ is in the closed
exterior half-plane of such a side, both distances to the ends
are strictly below the side length. To see this:

* At a seam (also either piece subdivided by $0$), or between
  consecutive cut sites, use the common inner witness at radius
  at least one, the pivot or shared cut partner. In a midpoint
  frame with side length $a$ and witness $(0,h)$, the squared
  norm of the tested point is at most $1-h^2\le a^2/4$. Equality
  in a distance bound by $a$ would require a side endpoint itself.
* On the remaining sides use
  [1963, local comparison (1)](../matching-junction-locality-1963/theorem.md):
  the two witnesses are on the open inner side, at least one from
  their own respective ends and at most one from the opposite ends,
  each other and the tested point. For $56,47$ take $(4,7),(5,6)$
  respectively. For $6X_f,X_e2,7Y_f,Y_e1$ take
  $(7,Y_f),(Y_e,1),(6,X_f),(X_e,2)$, respectively, by the first
  and last cut cells and arms.

The same comparison holds for any point of $K$ against the sides
of the retained active polygon: there use the intact seams and
the two additional ordinary sides $62,71$ with witnesses
$(7,1),(6,2)$ respectively, all active. Thus every point of $K$
on a given retained unit circle is inside the corresponding
retained polygon angle.

**Flanks.** At a pin in $H$ the high neighbors in $H$ make one
consecutive block (checked for every word); at an $E$ pin the
block is its one support or consecutive pair. Start the
[1899 acute scan](../exposed-targets-pinned-distance-degree-1899/theorem.md)
at a diameter for active pins, a unit otherwise. A ray at distance
$d$ is acute to the starting ray by (2). Any intervening low
target visible at the starting scale would force a strictly smaller
distance at the later target. The ray order at a vertex is its
polygon angle and at an interior pin is cyclic. For an exterior
$E$ pin, the closed facing sides lose all their ends even as
$d$ targets by the preceding comparison. The remaining far chain
is in angular order inside a half-plane, since a ray exits a
convex polygon just once; tangent sides also lose their ends.
For a pin on a side use its inward semicircle, excluding the ends
of that side.

Consequently a possible target in $H$ at $d$ must neighbor the
high block, with just one allowance: if the pin is inactive one
may pass over $0$ and test the next position as well. The leaf
itself is always tested when adjacent. For a pair within $H$
impose both directions.

**Ordered lists.** At an active $W$ let $P,N$ denote its
predecessor and successor in $H$. Inside its angle from the $N$
ray toward the $P$ ray the unit neighbors occur in the following
order, dropping absences:

1. the extension in $H$ before the diameter block;
2. the ordinary double with $P$;
3. all singles supported at $W$, in angular order;
4. the ordinary double with $N$;
5. the extension in $H$ after the diameter block.

The two extension positions are read in polygon order among the
other $H$ sites. A preceding active extension is at $D$ from $P$,
or a preceding cut extension at one from the cut predecessor;
a point of $E$ sees these predecessors at most at one or strictly
below one, respectively. The reversed statements hold at $N$.
These incidences and the uniqueness of the two extension slots
are checked directly in the verifier. The closed exterior test
places $E$ entries inside the angle. Distance to $P$ decreases
strictly along the unit arc and distance to $N$ increases strictly,
proving the order including the ordinary doubles. This list also
applies to $W=0$, where there are no $E$ entries.

In any such list containing one end of a proposed $d$ pair,
erase entries high to the other end. The tested occurrence must
be first or last of those remaining. A closed disk of radius
$d<1$ cuts the unit circle in a short arc if it contains two
distinct entries. Between two such entries all intervening
positions are strictly inside the disk, since the list spans
less than $\pi$. If the other end is $P$, the occurrence must
be first, and if $N$, last, by strict monotonicity. Apply this
rule at every occurrence of either end.

## 4. Inside $E$: at most the two doubles can tie one another

We prove
$$
              TS_j<d\quad (T\in E,\ j=2,3,4).                \tag{6}
$$
This needs a signed terminal argument, since an unselected seam
junction is not itself a site. We adapt the local comparison of
[2293 §5](../bare-six-vertex-diameter-path-strict-no-cuts-all-orders-2293/theorem.md)
with the actual arms on the cut side, not a no-cut assumption.

First, neighboring seam junctions satisfy
$$
                    S_2 S_3,\ S_3 S_4<2-D<d .                \tag{7}
$$
To give the computation, let $\alpha,\beta$ be the two successive
turns on the retained path, the angles between the two retained
mate rays at the respective pivots. Set $a=\sin(\alpha/2)$,
$b=\sin(\beta/2)$ and let $u,v$ be the two offsets in (1).
The two outer diameter edges of this three-edge path cross, so
the inward bisectors point to the same side of the central edge.
Squaring the alternating sum of the three diameter vectors gives
the squared end-to-end distance
$D^2-8D^2ab\cos((\alpha+\beta)/2)\le1$.
The junction distance squared is
$1-p+2uv\cos((\alpha+\beta)/2)$ by expanding, using
$2Du\cos(\alpha/2)=p+u^2$ and its mate. Now
$$
 \cos(\alpha/2)-\sigma/u
 =\frac{\sigma a^2}{\cos(\alpha/2)+\sqrt{1-D^2a^2}}
 \le \frac{\sigma a^2}{\sqrt3},
$$
and similarly for $\beta$. As $ab\ge p/(8D^2)$ and
$\max(a,b)\le1/(2D)$,
$\sigma(a/b+b/a)\le\sigma(2/p+1)<\sqrt3$.
Subtracting products gives
$\cos(\alpha/2)\cos(\beta/2)-\sigma^2/(uv)<ab$.
This proves (7) since $1-p+2\sigma^2=(2-D)^2$.

By (1) only $T$ supported by $j$ needs checking in (6). For
$j=3$ the arc at $3$ runs between $S_2$ and $S_4$ and short-arc
clipping gives (6) by (7).

For a terminal seam use the following two rows. In each, $A,B,R$
are consecutive retained path letters; $U,V$ are actual inactive
sites at unit distance from $A,B$ respectively.
$$
 \begin{array}{c|cc}
    (A,B,R)&U&V\\\hline
    (1,2,3)&X_e&Y_e\\
    (5,4,3)&J_{56}&J_{47}
 \end{array}
$$
Use coordinates with $A$ left and $B$ right on a horizontal axis,
reflecting so $R$ is above. Then $U$ is above and $V$ below.
In the first row these are strict sides by the polygon $H$.
In the second row $6$ is below and $7$ above by active order.
To check $U$ is above, write $x=A6$. The angles of $A6$ and
$AU$ with $AB$ have cosines respectively at least
$(p+x^2)/(2Dx)>x/2$ and $D/2>x/2$, since $B6,BU\le1$.
If $U$ were on the lower side or axis the separation would
have cosine greater than $x/2$, impossible for $6U=AU=1$.
Apply the same argument at $B$ with $7$ to place $V$ below.

At $A$ the ray $AS_B$ lies strictly between $AB$ and $AU$.
Indeed $S_B$ lies inside triangle $ABR$ on the bisector from
$B$ to the midpoint of $AR$. Also
$\angle BAU\le\arccos(D/2)<\pi/3<\angle BAR$ and
$RU<1=RS_B$ by the arms or the double supports. Since
$AU=AS_B=1$, $AU$ is closer in angle to $AR$.

Every $T\in E$ supported by $B$ lies on the short unit arc at
$B$ from $V$ to $S_3$. In the second row these are exactly the
ends of its arc in $K$. In the first row $Y_e$ lies on the
arc from the junction of $6,2$ to that of $2,4$ (namely $S_3$).
It precedes all $E$ entries at $2$ in the unit list: it sees
the predecessor $X_e$ at one while they see $X_e$ below one.
The arc at $2$ ends toward $S_3$ in this order since distance
to the retained successor $4$ increases to one in the retained
polygon angle. The latter angle lies inside the $H$ angle.

All rays from $A$ to $K$ have signed angles in
$(-\pi/2,\pi/2)$ from $AB$ by the disk at $B$. On the arc just
described, if the angle of $AT$ is at most that of $AS_B$,
then $S_BT<UT\le d$ by the ray order and because $T$ is on no
cut. On the portion above the ray $AS_B$, each component is
bounded by $S_3$ if applicable or intersections $Z$ with the ray:
$V$ has negative angle. At $Z$, $BZ=1$ and the triangle
inequality is strict, so $\sigma<AZ\le1$ and $S_BZ=1-AZ<2-D$.
By (7) and short-arc clipping, that whole portion too is strictly
within $d$ of $S_B$. This completes (6).

Finally a single on any retained circle is strictly bracketed
on its arc by a position on each side: the seam junction, the
ordinary double, or the actual arm for a side of the occupied
jump. The seam and ordinary junctions are the corresponding arc
ends; the arms lie on that arc and bracket the singles by the
unit-list order, replacing the geometric ends on the cut sides.
Given any other site of $E$, the bracketing positions are within
$d$ of it by (6) or because they are actual inactives and the
tested site is on no cut. Strict clipping proves that the single
cannot tie it. Only $J_{56}J_{47}$ remains inside $E$.

## 5. Two opposite receivers

Let $P=r$ and write $L=0$, $U=r-1$, $V=r+1$, so the successive
rays from $P$ to $U,L,V$ have positive angular gaps
$\alpha,\beta$. Their total is below $\pi/3$ since $UV<1$ and
all three rays end at distance $D$. We show there cannot be
inactive sites $Z,T$ with
$$
         ZU=TV=1,\qquad ZL=ZV=TL=TU=d .                       \tag{8}
$$
The sites would be distinct, and need not be singles for the
argument.

By equal distances the ray $PZ$ bisects the angle between $PL$
and $PV$; the opposite direction gives $ZL>D$. Similarly $PT$
bisects the angle between $PU$ and $PL$. Write $x=PZ,y=PT$.
For $\theta=\alpha+\beta/2$, the equation $ZU=1$ gives
$x^2-2D\cos\theta\,x+p=0$. This polynomial is negative at one:
$$
        \cos\theta>\cos(\alpha+\beta)>1-1/(2D^2)>D/2 ,
$$
where the last inequality holds for $1<D\le2/\sqrt3$ by
$(D-1)(1+D-D^2)>0$. Since $x\le1$, necessarily
$$
              x=\frac{p}{D\cos\theta+
                              \sqrt{1-D^2\sin^2\theta}}.
$$
This is strictly increasing in the acute angle $\theta$ in
the range used. The same expression gives $y$ with $\alpha$
and $\beta$ interchanged. Subtraction of the squared distances
in (8) now gives
$$
  1-d^2=4Dx\sin((\alpha+\beta)/2)\sin(\alpha/2)
        =4Dy\sin((\alpha+\beta)/2)\sin(\beta/2).
$$
If $\alpha>\beta$, then $x>y$ and the first product is strictly
larger; the reverse inequality fails symmetrically. Thus
$\alpha=\beta=u<\pi/6$, $x=y$ and $\theta=3u/2<\pi/4$.

The denominator for $x$ exceeds
$(D+\sqrt{2-D^2})/\sqrt2$, decreasing for $D>1$ in our range
and hence at least $\sqrt{2/3}+1/\sqrt3>1.393$.
Consequently
$$
                 ZT=2x\sin(u/2)
                   <\frac{.518\,(2.155)}{1.393}\sigma
                   <.82\sigma<w\le m .
$$
Here $2\sin(\pi/12)=\sqrt{2-\sqrt3}<.518$ and $w>\sigma$
by rationalization. This contradiction proves the exclusion.

## 6. Reproducible count

Run **python3 -IB verify.py** with assertions and compare
[replay.txt](replay.txt). For each $c=2,\ldots,9$,
[verify.py](verify.py) tries the three positions of $r$, every
binary word of $c-2$ cut steps and every weak composition of
$9-c$ singles among the seven retained supports. Singles at each
support are labeled in order, not merged or truncated. Thus there
are $3\cdot 2^{c-2}\binom{15-c}{6}$ layouts at $c$. In code,
$8,9$ are the first cut endpoints on $X,Y$, subsequent ones
use birth order, singles use the remaining labels through $16$,
and $17,18$ denote $J_{56},J_{47}$.

The exact high incidences are set by §1 and checked to total
$6+20$. The program tests both directions of every low pair
against §3, using the flank rule only when the target is in
$H$, and excludes pairs in $E$ involving at least one single
by §4. The resulting candidates are an **upper set** for actual
$d$ pairs, not a list of realizations.

| $c$ | layouts | largest bound | exactly 20 | exactly 21 |
|---:|---:|---:|---:|---:|
| 2 |5148|21|81|6|
| 3 |5544|20|28|0|
| 4 |5544|20|32|0|
| 5 |5040|20|18|0|
| 6 |4032|20|4|0|
| 7 |2688|19|0|0|
| 8 |1344|18|0|0|
| 9 |384|17|0|0|

In all $82$ layouts reaching twenty for $c>2$, a count of
twenty would require **every** candidate; the verifier finds
(8) with two singles. For $c=2$ the verifier checks each of the
$81+6\cdot21=207$ twenty-element subsets separately. Of these,
$183$ force (8) using inactive receivers; every remaining subset
includes both $16,27$ (and also the double pair), contrary to
(5). These are tests of actual required pairs: if there are
twenty or more ties, choosing any twenty of them produces one
of the tested subsets. Thus no layout admits twenty actual
$d$ pairs. This proves the theorem. $\square$

The linked public local results were checked at
[commit b3b860e](https://github.com/blakestone-x/math/tree/b3b860e28e1577435edffe9fee6c74677cb798e0/Erdos-132-convex-lattice).
This is a computer-assisted mathematical argument, not a
proof-assistant certificate or an external review.
