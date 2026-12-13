# A sharp one-point extension bound for nine anchors

For a finite planar set $T$, let $\Delta(T)$ denote its set
of distinct positive distances. We count possible positions
of an extra point, not joint realizations of a set of extras.
Positions need not use the same new length. They need not
even preserve the original diameter.

## 1. Statement

Let $A$ consist of nine distinct planar points with diameter
$D>1$. Every distance below $D$ is at most one. All those
strictly below one (the **lows**) belong to a list
$$
        0<\lambda_1<\cdots<\lambda_7<\lambda_8=1,\qquad
        \lambda_{h+1}\le2\lambda_h\quad(1\le h\le7).
$$
The list may be padded; not every entry must occur.

* Six letters $B,P,K,F,Q,O$ occur in this cyclic order,
  with $BF=PQ=KO=D$ and $BP,FQ,PK$ low. Other diameter
  pairs among the letters are allowed.
* The other three points $X,Y,W$ are mutually low, each at
  distance at most one from all six letters. Their **exact**
  unit neighbors among the letters are respectively
  $\{B,P\},\{F,Q\},\{P,K\}$.
* At least one of $BQ,PF$ equals one. Assume either that
  both are at most one or that $D\le6/5$.

**Theorem.** Under these assumptions
$$
       8\le|\Delta(A)|\le9,\qquad
       \#\{Z\in\mathbb R^2\setminus A:
                     |\Delta(A\cup\{Z\})|\le9\}\le4.            \tag{1}
$$
The distance counts include one and the original diameter.
Both the lower bound eight and the extension count four
are attained together. No ladder, scale or radius restriction
is imposed on the additional distances. In particular, when
$|\Delta(A)|=8$ the ninth value may be different for **each**
possible extension, and may exceed $D$.

Consequently in **any** finite set of $n$ sites containing
these nine, at least $\max(0,n-13)$ of the other sites each
make a ten-site set determining at least ten lengths. In the
eight-distance case each such site must contribute at least
two distinct lengths not already present among the nine.
The larger set need not have $D$ as its diameter. This is a
local result, not a proof of the unrestricted rare-distance
conjecture.

We use the anchor chart and rank tests of
[2305 §§2–5](https://github.com/blakestone-x/math/blob/9d8a6f636d2e18376f0039d570cd24fec1093836/Erdos-132-convex-lattice/five-auxiliary-induced-turn-sharpness-2305/theorem.md).
Its five-auxiliary conclusion alone would not suffice: it
tests a common list of distances including those **between**
auxiliaries. The proof below uses no such distances.

## 2. Geometry of a possible extension

Each letter is strictly exposed among the six by the tangent
of a diameter disk at its mate. Thus no line contains more
than two letters. Likewise $X,Y,W$ are not collinear: all
three are on the boundary of the intersection of closed
unit disks at the letters, and the open segment between
any two distinct points in that intersection lies strictly
inside every disk. Also $D<\sqrt2$: if $BQ,PF\le1$, Ptolemy
gives $D^2\le BP\cdot FQ+BQ\cdot PF<2$, and otherwise
$D\le6/5$.

Call a point counted on the right of (1) an extension.
In this section suppose at least eight distances in $A$
are already known, including one and $D$. Let $J$ be the
set of squares of these eight distinct lengths. Put
$$
                     g=\min_{s\ne t,\ s,t\in J}|s-t| .
$$
For a fixed extension $U$, the nine squares $(TU)^2$ for
$T\in A$ use the values in $J$ and at most one further
value $q_U$. Any distance already occurring among
the anchors but not represented in $J$ must itself consume
that remaining slot. We do not suppose $q_U=q_V$ for
different extensions.

### Removing the diameter restriction on U

At least one distance from $U$ to the nine anchors is at
most $D$. Otherwise they would all have to equal a single
new radius $r>D$. Center a circle of radius $r$ at $U$.
Relative to any one letter, each of the other five has
angular displacement in absolute value at most
$2\arcsin(D/(2r))<\pi/3$. Thus the six lie on an arc of
width less than $2\pi/3$. On that arc the chord increases
strictly with angular separation, so only the extreme pair
could realize the maximum length among the letters. This
contradicts the three specified diameter pairs. The triangle
inequality therefore gives
$$
                       TU\le2D<3\qquad(T\in A).              \tag{2}
$$
No restriction on the distance between two extensions
is used here.

### Excluding false copies near the anchors

Every anchor separation is at least $1/128$ by the ratios.
For any extension $U$ and any $T\in A$ we have
$$
             TU\ge \min\{1/256,\ g/(4D)\}.                    \tag{3}
$$
Otherwise $(TU)^2$ is outside $J$ and must be the one
new value $q_U$. It cannot already occur among the anchors,
so all anchor-pair squares are in $J$. For every $H\in A$
other than $T$, the triangle inequality gives $HU>TU$,
so $(HU)^2$ is in $J$ too. But
$$
        |(HU)^2-(HT)^2|\le4D\cdot TU<g
$$
by (2). Hence $HU=HT$ for the other eight anchors,
impossible since their common perpendicular bisector would
contain at least five letters.

## 3. Two private values and a thin annulus

Let $U,V$ be distinct extensions. Suppose both lie in a
rectangle of squared diagonal $E$. Write $t=4D\sqrt E$
and suppose
$$
                              3t<g .                         \tag{4}
$$
Call an anchor $H$ changing if $HU\ne HV$. At least four
letters and one of $X,Y,W$ change, by the perpendicular
bisector test. At each anchor
$$
                   |(HU)^2-(HV)^2|\le t
$$
by (2). A changing pair of squares cannot consist of two
members of $J$. Split the changing anchors into classes:

1. $q_U$ at $U$ and a known value at $V$;
2. a known value at $U$ and $q_V$ at $V$;
3. $q_U$ at $U$ and $q_V$ at $V$.

An absent private value just makes the corresponding classes
empty. In class 1 the known value is unique, since it is
within $t$ of $q_U$ and $2t<g$. The same holds for class 2.
Each class thus has at most two members by intersection of
two circles with distinct centers, including when one radius
is one or $D$. Since at least five anchors change, **all
three classes must occur**. In particular $|q_U-q_V|\le t$
by class 3. The known values in classes 1 and 2 differ by
at most $3t<g$, so are the very same $s\in J$. Both private
values are within $t$ of $s$. Thus a necessary condition
for two distinct extensions in such a rectangle is:

> For one common $s\in J$, at least four letters and at least
> one measured site have squared distances from $U$ in
> $[s-t,s+t]$.

This is used only to **exclude** a collision. The test does
not require an actual collision when the annulus is possible.

## 4. Exact interval exhaustion

Use the [complete checker](turns.cpp). Its [diff](delta.diff)
is against the [pinned 2305 source](https://github.com/blakestone-x/math/blob/9d8a6f636d2e18376f0039d570cd24fec1093836/Erdos-132-convex-lattice/five-auxiliary-induced-turn-sharpness-2305/turns.cpp),
SHA-256
~~~text
688579b7b976e5a6d3d593b61e114fe4effdee5c6103fe25a9564692e8ae6951
~~~

We detail exactly which parts transfer and how to read the
exhaustion. Starting with $BQ=1$ or swapping $B,P$ and $F,Q$
and reflecting, the five modes of 2305 are unchanged. The
first three allow the other tested length to be unit or
low; the two forks have it equal to $D$ and retain $D\le6/5$.
The four primary parameters, short-turn choices at the
shared measured arc, reconstruction of $K,O$, squared-rank
walks and ratio tests of 2305 §§2–3 are solely constraints
on the anchor set $A$. They are necessary here without using
any extension. In the forks those tests alone give zero open
boxes. Only the other three modes use the population test.

At a terminal trial, the greedily selected disjoint squared
low intervals represent that many distinct actual anchor
lengths in any true realization in the box. Eight lows are
impossible. Fewer than six defer population rejection. With
six or seven selected lows take their true values squared,
one and $D^2$ as known for the fixed realization.

* **Seven.** These nine values must already account for
  every squared distance to an extension. The two known
  distances to $X,W$ and a choice of side give at most
  one point by the circle formulas of 2305 §4. Check
  compatibility at all other anchors. Counting surviving
  formulas overestimates possible positions, including
  tangencies.
* **Six.** These give the eight squares $J$ of §§2–3.
  The formulas of 2305 §4 enumerate extensions separately
  according to how many of the distances to $X,W,Y$ are
  known. Two known suffice for ordinary circle intersections;
  if only one is known, intersect its circle with the
  perpendicular bisector of the other two anchors. When
  none is known, the only possible point is the circumcenter.
  If the signed doubled determinant is not bounded away
  from zero by $1/64$ on the box, simply allow one extra
  point rather than divide. Otherwise enclose that point
  and use all the same spoke tests. Every formula with
  fixed known choices and sign gives at most one actual
  position in a fixed realization even though its unknown
  distance is free.

The solver makes the following changes to the population
test.

* By (2) coordinates relative to $Q$ may be clipped to
  $[-3,3]$. With the eight known squared intervals in
  increasing true order $[l_j,h_j]$ set
  $g_0=\max(0,\min(1,\min_{j<8}(l_{j+1}-h_j)))\le g$.
  For a given candidate, intersect intervals for all
  forced unknown squares and those disjoint from every
  known interval with
  $$
       \left[\min(1/65536,\ g_0^2/(16D^2)),\ 4D^2\right]
  $$
  by (2)–(3). If the interval for $D^2$ lacks a positive
  lower endpoint, zero is safe for the left bound. The
  intersection is started afresh for every candidate,
  so no private value is carried between positions.
* When considering a union of candidate rectangles, let
  $E$ be the squared diagonal of their bounding rectangle.
  Test (4) by $144D^2 E<g_0^2$ with strict interval
  separation; otherwise do not merge. If this passes,
  test the common annulus of §3, using outward padding
  $\sqrt{16D^2 E}$ on squared distances. A possible hit
  is counted whenever the rectangle's squared distance
  interval to the anchor can be within that padding of
  the known interval. If some known interval allows at
  least four letters and at least one measured site, do
  not merge. In every other case §3 proves that the
  bounding rectangle has capacity at most one. This
  works even if the individual candidates were computed
  with different choices of the omitted length.
* A candidate is either inserted or merged into just one
  entry. Hence every possible actual extension remains
  covered, with capacity at most one per entry. The
  number of entries never decreases. Stop counting at
  five, and include the possible unenclosed circumcenter.
  If the upper count falls below five, this box cannot
  contain an anchor set with five extensions.

Interval endpoints are integers in units $2^{-34}$, with
outward rounding, signed 128-bit products and exact corrections
to square-root seeds. The bisections include both endpoints
at every split. As in 2305 §5, the primary depth is 19.
From primary depth $i\ge7$ use $i+2$ halvings in the
$K$ search and twelve in the $O$ search for $i<13$, otherwise
$i+2$ in the latter. Trials with insufficient precision
defer rejection. The [replay](replay.txt) has zero open
boxes in all five cases, with extension-rejection counts
52475, 136904, 114060, 76591 and 4627.

To see **both** conclusions in (1), follow the chart for
any actual anchor set. Every purely geometric and rank
test must pass along its true parameters. An exhaustion
with zero open boxes must therefore reject its true
parameters via a population test, and that can happen
only with at least six disjoint low intervals. In particular
an anchor set with fewer than six lows would survive all
subdivisions even if it had no extensions, contrary to
the replay. Hence there are at least eight distances,
including one and $D$. If there were five extensions in
the plane, the population tests above could not reject
the true parameters either. Their mutual distances are
never tested. This completes the proof of (1).

## 5. An exact attaining frame

Use the regular two-hexagon construction of
[2305 §1](https://github.com/blakestone-x/math/blob/9d8a6f636d2e18376f0039d570cd24fec1093836/Erdos-132-convex-lattice/five-auxiliary-induced-turn-sharpness-2305/theorem.md).
Set $r=(\sqrt{33}-3)/6$, so $r^2+r=2/3$, and put
$$
 A_j=\frac1{\sqrt3}(\cos(j\pi/3),\sin(j\pi/3)),\quad
 Z_j=r(\cos(j\pi/3+\pi/6),\sin(j\pi/3+\pi/6))
       \quad(0\le j<6).
$$
Take the letters $A_0,\ldots,A_5$ in order and the three
measured sites $Z_3,Z_0,Z_4$ respectively. Both tested
cross distances are one. Each $Z_j$ is at one from precisely
$A_{j+3},A_{j+4}$ among the letters, subscripts modulo six.
The squared distances of these nine anchors are exactly
$$
       1-2r,\ r^2,\ 1/3,\ 1-r,\ 3r^2,\ 4r^2,\ 1,\ 4/3.
$$
Inserting $1/4$ between $r^2$ and $1/3$ gives the required
ladder in squares (successive ratios at most four).
Adjoining any one of $Z_1,Z_2,Z_5$ or the origin leaves
this eight-element set unchanged. The [exact checker](example.py)
uses the hexagonal basis with squared norm
$(x^2+xy+y^2)/3$ and $r^2=2/3-r$. Thus these four are
**all** positions in the plane producing at most nine
distances with this frame. Adding any further distinct
sites proves sharpness of the bad-site count at larger
orders; deleting any of the four gives the smaller orders.
$\square$

## Reproduction

Use GCC C++20 and Python 3 with assertions enabled.

~~~sh
g++ -std=c++20 -O3 turns.cpp -o turns
./turns | diff -u replay.txt -
python3 -IB example.py | diff -u example.txt -
~~~
