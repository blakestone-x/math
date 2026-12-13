# A six-vertex diameter path and a disjoint edge: the weak no-cut case

**Theorem.** Let nineteen distinct planar sites have at least nine
strict convex-hull vertices. Suppose their diameter graph is a
six-vertex path, a disjoint edge and eleven isolates. Scale the
second-largest distinct distance to one, and suppose no two
diameter isolates form a unit pair. Write $D>1$ for the diameter
and $m$ for the minimum distance. If
$$
                   m\ge w:=\sqrt{D^2-1/4}-\sqrt3/2 ,
$$
then two different positive distances occur on at most nineteen
unordered pairs each.

The proof is computer-assisted. We use four literal readings of
the local theorem of [1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md)
to force the full set of active unit pairs. An equilateral
triangle then gives a two-parameter chart for the eight active
sites. Even **one** of the required double contacts would force
a violation of the low-distance list. The contradiction uses all
lower ranks, not an assumption that the third-largest distance
must be rare. No claim is made here for cuts, the strict gap,
larger point counts or the full conjecture.

## 1. The eight active letters

Assume the contrary. There are six diameter pairs, so every other
length has multiplicity at least twenty. There are at most seven
**low** lengths, meaning strictly below one: $9\cdot20+6>171$.
By [1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
successive realized lengths up to one have ratio at most two.
Thus all lows belong to a list
$$
       0<\lambda_1<\cdots<\lambda_7<\lambda_8=1,\qquad
                  \lambda_{j+1}\le2\lambda_j .
$$
If necessary prepend successive halvings of the smallest length.
In particular **all** positive distances are at least $1/128$,
including when fewer than seven lows are realized.

The eight active sites (diameter endpoints) are strictly extreme
by their mates' diameter disks. Use $ab$ for the unordered pair
of letters $a,b$, and $d_{ab}$ for its length. Name the path
$0,4,1,5,2,6$ and the remaining diameter $37$. The order can be
taken counterclockwise as $0,1,2,3,4,5,6,7$ after reflection and
naming the ends of $37$. Indeed disjoint diameters cross by
strict diagonal sum. Thus $37$ separates $0,1,2$ from $4,5,6$,
and $04,15,26$ give corresponding orders along those two arcs
in the same cyclic direction. Crossing of $14$ with $26$ excludes
$2$ in the middle of the first triple; crossing of $25$ with $04$
excludes $0$.

The three diameters $04,26,37$ induce no further diameters on
their six endpoints. Two of their directions modulo $\pi$ have
smaller angle at most $\pi/3$. Orient at this angle and exchange
heads: the unchanged sum vector has length at least $\sqrt3 D$
while both exchanged lengths are at most one. Consequently
$D\le2/\sqrt3<6/5$.

Call an active unit pair a mark. The mark set is contained in
$$
                     M_0=\{03,05,16,24,27,36,47\}.
$$
If a mark does not meet an edge of the perfect matching
$04,15,26,37$, the two crossing diagonals on the four letters must
both be diameters by strict diagonal sum. This gives a three-edge
diameter path between the marked ends, allowing only $05,24,16$.
Otherwise the mark crosses two matching edges, so it has cyclic
separation at least three. Separation four and the separation-three
pairs $14,25$ are diameters. This gives the displayed superset;
in particular all consecutive gaps are low.

## 2. Forcing the seven marks

A unit support of an inactive site is necessarily active by the
no-cut hypothesis. There are at most two supports by the abstract
local theorem of [1030](../second-distance-local-degree2-1030/README.md).
Call a site with two supports a double.

Each double uses a distinct gap between successive active letters.
For completeness, intersect the closed unit disks at the eight
actives. A midpoint of two inactive sites is strict in all disks.
For a letter $Z$ choose a diameter mate $P$. If $P$ has no other
mate, it violates only the disk at $Z$. Otherwise, with other
mate $V$, set $F=(1-t)P+tV$, $t=1-1/D$. Then
$$
 FV=1,\quad FP=D-1,\quad FZ^2=1+tVZ^2>1,\quad
 FW^2\le1-t+t^2D^2<1\quad(W\in A\setminus\{P,V,Z\}),
$$
where $A$ is the active set. Use the squared-distance identity for
a convex average and $D(D-1)<1$. Moving the violating point toward
the strict midpoint until it enters the disk at $Z$ ensures a
positive arc for each circle. These arcs are connected by short-arc
clipping. Their negative outward normals in the arc interiors
strictly expose their centers among the active letters, so the
arcs follow the active order.

At a double $X$ the two circles meet transversely and all other
inequalities are strict. It is the transition of two successive
arcs, each gap occurring at most once since all eight arcs are
positive. In counterclockwise traversal from the arc at $U$ to
the arc at $V$, the outward normal turns through an angle in
$(0,\pi)$, hence $\det(X-U,X-V)=\det(V-U,X-U)>0$. In particular
$X$ is the **left** unit intersection for the directed gap $UV$.

The seams $01,45,12,56$ each have a common diameter mate at
their two ends. None can support a double. For a span $z<1$
with common mate $P$, the nearer unit intersection has distance
$$
 \sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}
 =\frac{D^2-1}{\sqrt{D^2-z^2/4}+\sqrt{1-z^2/4}}<w\le m
$$
from $P$, using the strict increase in $z$. The other intersection
is more than $\sqrt3>D$ away. This exclusion includes **$m=w$**.

Let $j$ count doubles, thus at the four ordinary gaps
$23,34,67,70$. Write $i$ for the number of inactive sites
without a unit support and $a$ for the number of missing marks
from $M_0$. Counting unit pairs gives
$$
             20\le 7-a+11-i+j,\qquad j-a\ge 2+i.              \tag{1}
$$
Use the six-letter local claim of 1838, not its nonagon conclusion.
In cyclic order $B,P,K,F,Q,O$ (reflection allowed) the pairs
$BF,PQ,KO$ are diameters. The indicated three low gaps $BP,FQ,PK$
occupied by actual doubles forbid the marks $BQ,PF$.

    BPKFQO      required gaps       forbidden marks
    432075        07 34 23               03 47
    076432        07 34 67               03 47
    234670        23 67 34               27 36
    670234        23 67 07               27 36

In each row choose the three doubles and seven more of the eleven
inactive sites. All ten are mutually low and within one of the six
letters. The three have exactly the indicated unit supports among
the six, and §1 gives the low list and diameter bound. In fact the
three diameters are induced, so the original
[1832](../three-diameter-three-junction-mark-obstruction-1832/theorem.md)
would suffice as well.

For $j=3$ at least two marks are missing, and for $j=4$ at least
four are missing. Both contradict (1). Hence $j=2$, $a=i=0$:
**every mark in $M_0$ is present** and two different ordinary
gaps have actual doubles.

## 3. A two-parameter chart from the equilateral triangle

Let $Z_k$ be the position of letter $k$, and let $J$ be the positive
quarter-turn. For $0<|Y-X|\le1$ put
$$
 L(X,Y)=\frac{X+Y}{2}+\frac{\sqrt{1-|Y-X|^2/4}}{|Y-X|}J(Y-X),
$$
the left unit intersection. Place the equilateral triangle from
marks $24,27,47$ as
$$
 Z_2=(0,0),\qquad Z_4=(1,0),\qquad Z_7=(1/2,\sqrt3/2).
$$

Set $x=d_{12}$, $u=(D^2-1)/x$ and $T=D^2=1+xu$.
From $d_{14}=D$ and positive orientation at $2,4,1$,
$$
 i_0=(x-u)/2,\quad R=(i_0,\sqrt{1-i_0^2}),\quad Z_1=xR.
$$
Since $d_{25}=d_{15}=D$ and $5$ is on the right of the directed
line $2$ to $1$, we obtain
$$
        H=\sqrt{T-x^2/4},\qquad Z_5=(x/2)R-HJR .
$$
The point $Z_4+uR$ has squared distances $1+2ui_0+u^2=T$
to $Z_2$ and $1+2(u-x)i_0+(u-x)^2=1$ to $Z_1$. It lies on
the same side of the line $2$ to $1$ as $Z_4$, hence on the
side required for $Z_6$. This fixes
$$
       Z_6=Z_4+uR,\qquad u=d_{46},\qquad
                       (x,u)\in[1/128,1]^2 .                  \tag{2}
$$
Here $12,46$ are both low, and the lower bounds come from §1.

Reflection in the perpendicular bisector of $45$ fixes $Z_1$
and interchanges $Z_2,Z_0$: their distances to $4,5$ are
$1,D$ and $D,1$, respectively, and they are on the same side
of the line $45$. Thus $d_{01}=x$. Around $Z_4$ the vector
$A_1=Z_1-Z_4$ must turn **clockwise** through the minor angle
with chord $x$ on the radius-$D$ circle to reach $Z_0-Z_4$,
since $(4,0,1)$ is positively oriented. Its cosine is
$1-x^2/(2T)$ and the sine of its magnitude is $xH/T$. Finally
$3$ is unit from $6,0$ and $(6,0,3)$ is positively oriented.
Therefore
$$
       Z_0=Z_1-\frac{x^2}{2T}A_1-\frac{xH}{T}JA_1,\qquad
       Z_3=L(Z_6,Z_0).                                       \tag{3}
$$
The base $60$ is low. Equations (2)–(3) give all eight points
without a sign choice. For a double at an ordinary gap $(a,b)$
in the directed list $(2,3),(3,4),(6,7),(7,0)$, its position
is $L(Z_a,Z_b)$ by §2. Its other six active distances are low.

## 4. Closed interval exhaustion

Run `python3 -IB verify.py | cmp - replay.txt` in this directory,
with assertions enabled. The initial diagnostics check the active
orders, possible marks and four six-letter implications. The
two-parameter verification then starts with the entire closed
square in (2), without imposing any further ordering on $x,u$.

All intervals use integer endpoints in units of $2^{-40}$.
Addition and subtraction are exact on this grid. Products and
quotients take extrema at corners with outward integer floor and
ceiling; denominators are checked strictly positive. Squaring
uses zero at a sign change, and square roots use integer square
root after rescaling, adding one grid unit at the upper end. A
negative upper radicand or an empty required intersection excludes
that possibility. In $L$ the squared base is intersected with
$[1/16384,1]$ before either radical or division.

For each box check that the six squared active diameters meet
the interval for $T$, the seven squared marks meet one, and all
other squared active distances meet $[1/16384,1]$. Keep the
intersected low intervals, including the direct estimates for
$x^2,u^2$. Sort these by upper endpoint, selecting an interval
whenever its lower endpoint strictly exceeds the upper endpoint
of the last selected one, starting with the first interval.
Eight selected intervals require eight different actual low
values and exclude the box. Overlapping intervals are never
assumed to indicate equal lengths.

Test each possible actual double separately. Append its six other
squared distances, intersected with the same low range, to the
active low intervals and repeat the seven-value test. A failure
for one gap rejects only that gap. A box that passes the active
tests survives for subdivision if **even one** gap survives.
This is conservative since §2 requires two. Subdivide both
coordinates at their lower grid midpoints retaining both closed
halves. A survivor at depth eighteen would abort, not count as
excluded.

The [replay](replay.txt) gives 5,329 box visits and 3,997
excluded leaves, maximum depth eleven and no open box. Every
hypothetical realization would survive with its actual double,
a contradiction. $\square$

This is an integer interval certificate, not formal verification;
the local 1838 computation is a separate input. Linked dependencies
were read at
[commit dbc4137](https://github.com/blakestone-x/math/tree/dbc4137f03d35c208495fb8eb2623bcbf4227971/Erdos-132-convex-lattice).
