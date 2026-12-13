# Nine designated sites force distances outside a seven-step ladder

A local incidence theorem at arbitrary order. The five-auxiliary
result [2305](https://github.com/blakestone-x/math/blob/9d8a6f636d2e18376f0039d570cd24fec1093836/Erdos-132-convex-lattice/five-auxiliary-induced-turn-sharpness-2305/theorem.md)
required all mutual distances of the auxiliary sites to obey
a short list. Here these distances need not obey that list or
a prescribed minimum-separation bound. This difference permits an
application to configurations with arbitrarily many low ranks.

## 1. A sharp bound on sites, and a count of incidences

Let $S$ consist of $n$ distinct planar sites of diameter $D>1$.
Fix one palette
$$
 \mathcal L=\{\lambda_1,\ldots,\lambda_7,\lambda_8=1,D\},
 \qquad 0<\lambda_1<\cdots<\lambda_7<1,\qquad
 \lambda_{h+1}\le2\lambda_h\quad(1\le h\le7).
$$
Entries may be unused. Let the **nine anchors** be six
distinct letters $B,P,K,F,Q,O$ in cyclic order and three
other distinct sites $X,Y,W$. Require the following.

1. Every distance among the nine belongs to $\mathcal L$.
   The three pairs $BF,PQ,KO$ are diameters, and $BP,FQ,PK$
   are low (below one). Extra diameters among the letters
   are allowed.
2. The three measured sites $X,Y,W$ have mutually low
   distances and are at distance at most one from each letter.
   Their exact unit contacts among the letters are respectively
   $\{B,P\},\{F,Q\},\{P,K\}$.
3. At least one of $BQ,PF$ equals one. Either both are at most
   one or $D\le6/5$.

A **spoke** is a pair consisting of one anchor and one of
the $t=n-9$ remaining sites. Call it bad when its length
does not belong to $\mathcal L$. Beyond the diameter bound
we impose **no** condition on distances involving nonanchors.

**Theorem.** At most four nonanchors have all nine spokes
in $\mathcal L$. In particular at least $\max(0,n-13)$
distinct nonanchors have a bad spoke. This bound on the
number of sites is best possible for every $n\ge9$.

For the total number $b$ of bad spokes, counted separately,
$$
 b\ \ge\ \max\left(0,n-13,\;
     \max_{1\le h\le8}\left\lceil
       \frac{(17-h)t}{2}-\frac{5508}{h}
     \right\rceil\right).
                                                               \tag{1}
$$
Here $h$ ranges over integers. The leading coefficient eight
in $b\ge8t-5508$ cannot be improved. We do not assert that
the constant 5508 or the whole finite incidence bound is sharp.

**Consequence for rare distances.** Normalize the second-largest
distance of a putative counterexample to Erdős–Pach #132 to
one. The planar diameter bound gives a rare diameter, so every
lower rank is rich. Consecutive lengths up to one have ratio
at most two by [1319](https://github.com/blakestone-x/math/blob/9d8a6f636d2e18376f0039d570cd24fec1093836/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md).
Take the seven **largest** actual low lengths and one; if
fewer lows occur, prepend successive halvings of the smallest
entry until there are seven. For anchors as in items 1–3
except possibly palette membership, either a pair among the
nine already falls below $\lambda_1$, or at least
$\max(0,n-13)$ other sites each have distance strictly below
$\lambda_1$ to one or more anchors, with (1) counting all
such spokes. Indeed every distance not in this particular
palette must be strictly below $\lambda_1$. No claim is made
that every configuration contains these anchors. For a general
set lacking the ratio property we use the stated palette
hypothesis, not an automatic choice of seven ranks.

## 2. A separation lemma with no condition between the sites

Each letter is strictly exposed among the six by the tangent
of the diameter disk centered at its chosen diameter partner.
In particular no line contains more than two letters.
Also $X,Y,W$ are not collinear: each is on the boundary of
the intersection of the six closed unit disks at the letters.
The open segment between two distinct points of that intersection
lies strictly inside every disk, hence inside the intersection.

Let $J$ be a finite set of at least two distinct known **squared**
lengths and put
$$
                  g=\min_{s\ne t,\ s,t\in J}|s-t| .
$$
Suppose every squared spoke of two distinct sites $U,V$
belongs to $J$ together with at most **one common additional**
squared length $q$. Then
$$
                             UV\ge g/(4D).                      \tag{2}
$$
In fact, if $UV<g/(4D)$, for each anchor $A$ we have
$$
           |AU^2-AV^2|\le(AU+AV)UV\le2D\cdot UV<g/2 .
$$
Thus at every anchor where the lengths differ, one square
is $q$ and the other is a member of $J$ strictly within $g/2$
of $q$. There can be only one such member. The two ordered
assignments to $U,V$ each allow at most two positions for $A$,
by intersection of circles centered at distinct sites. This
includes tangency and works when a known length is one or
the diameter. So at most four anchors have differing lengths.
But the perpendicular bisector of $UV$ misses at least four
of the letters and at least one of $X,Y,W$, giving at least
five. This contradiction proves (2).

## 3. The five-auxiliary argument revisited

Suppose five nonanchors have all nine spokes in the palette.
Use [2305 §§2–5](https://github.com/blakestone-x/math/blob/9d8a6f636d2e18376f0039d570cd24fec1093836/Erdos-132-convex-lattice/five-auxiliary-induced-turn-sharpness-2305/theorem.md)
as an algorithm and proof of the individual geometric and
interval tests, **not** as a theorem already permitting arbitrary
distances between the five sites. We give the transfer in detail.

* The chart, its orientation changes and all rank comparisons
  before the population test use only the nine anchors.
  Reading $BQ=1$ directly, or exchanging $B,P$ and $F,Q$
  and reversing the orientation, gives precisely the five
  cases of 2305, including the two cases with one tested pair
  at $D$. Those two retain $D\le6/5$ and need no population
  test. In the other three cases Ptolemy gives
  $D^2\le BP\cdot FQ+BQ\cdot PF<2$. Thus in all cases
  $D<\sqrt2$. In particular the coordinate clipping about
  $Q$ is valid. The lower cutoff $1/128$ on low **lengths**
  is used only on anchor pairs and on spokes at which ladder
  membership is required; it follows by the seven ratios.
* In any fixed true realization, greedily chosen disjoint
  squared-low intervals contain different true low values.
  More than seven is impossible. Fewer than six defer the
  population test. With seven, all allowed squared spoke
  values are known: the seven selected values, one and
  $D^2$. Two distances to the fixed anchors $X,W$ and a
  choice of intersection side give at most one point.
  The remaining seven spoke checks are necessary, without
  consulting another nonanchor. Counting the surviving
  formulas is an upper bound, even if formulas coincide.
* With six chosen lows, let $J$ consist of their six true
  squares and $1,D^2$. There is only one possible missing
  squared value $q$ in the **fixed palette**. The population
  formulas of 2305 §4 apply independently to each site.
  Two known distances among those to $X,W,Y$ give ordinary
  circle intersections. With just one known, the other two
  must agree, giving intersections of the known circle with
  their perpendicular bisector. With none known the only
  possibility is the circumcenter. An unenclosed circumcenter
  is conservatively counted as one extra possibility.
  The check of the remaining spokes requires the forced
  missing intervals at that site to have a common value
  between $1/16384$ and one. This is necessary; not requiring
  the checker to identify the same value at separate candidate
  sites is a relaxation. The true $q$ is still common when
  applying (2).
* We replace the **only** use of separation among auxiliary
  sites, the merger of candidate rectangles. In increasing
  order write the eight known intervals as $[l_j,h_j]$,
  with the last two enclosing one and $D^2$ respectively.
  Use the conservative lower bound
  $$
        g_0=\max(0,\min(1,\min_{j<8}(l_{j+1}-h_j)))\le g.
  $$
  If the intervals are insufficiently separated, this is
  zero and no merge occurs. For two candidate rectangles
  let $E$ be the squared diagonal of their bounding rectangle.
  Merge only if **strictly**
  $$
                            16D^2 E<g_0^2                      \tag{3}
  $$
  by outward interval comparison. Any true sites in that
  rectangle have separation at most $\sqrt E$, so (2)
  makes its capacity at most one. An unmerged individual
  formula already has capacity at most one per fixed
  realization. Each insertion either enlarges one containing
  rectangle or appends a new one. No candidate is lost,
  and stopping at a count of five cannot cause rejection.

These tests therefore preserve every proposed configuration
of the five sites even if their mutual distances are entirely
unknown. The [complete checker](turns.cpp) differs from the
[pinned source](https://github.com/blakestone-x/math/blob/9d8a6f636d2e18376f0039d570cd24fec1093836/Erdos-132-convex-lattice/five-auxiliary-induced-turn-sharpness-2305/turns.cpp)
only as shown in [delta.diff](delta.diff). The integer scale
$2^{34}$, outward endpoint arithmetic with signed 128-bit
products, corrected square roots, closed bisections, primary
depth 19 and extension subdivisions are unchanged. The new
gap is stored in the same squared-length units and (3) uses
the upper endpoint on the left and lower on the right.
The [replay](replay.txt) gives zero open boxes in all five
modes, with extension rejections 52312, 136904, 114060,
76591 and 4627. This proves the site bound.

## 4. Counting bad incidences and sharpness

For any two anchors, nonanchors with both corresponding
spokes good are intersections of two circles. The ordered
radii have $9^2$ choices, each allowing at most two sites.
For radii both one, the two possible positions are separated
by at least $\sqrt{4-D^2}>D$ since $D<\sqrt2$. For radii
both $D$ the separation is at least $\sqrt3 D>D$. Thus in
each of these two assignments at most one site belongs to
$S$. The other seven anchors already consume seven of the
$2\cdot9^2-2=160$ possible sites. This leaves at most 153
nonanchors for the given pair.

Write $g_z$ for the number of good spokes of nonanchor $z$.
Then
$$
             \sum_z\binom{g_z}{2}\le\binom92\cdot153=5508.
$$
For integer $g_z,h$, $(g_z-h)(g_z-h-1)\ge0$ gives
$\binom{g_z}{2}\ge h g_z-h(h+1)/2$. Now
$\sum_z g_z=9t-b$ gives (1).

For sharpness take the two hexagons and center of
[2305 §1](https://github.com/blakestone-x/math/blob/9d8a6f636d2e18376f0039d570cd24fec1093836/Erdos-132-convex-lattice/five-auxiliary-induced-turn-sharpness-2305/theorem.md)
with its exact nine anchors and palette. All four other
sites have every spoke good. Deleting any of the four
gives the smaller orders. For larger orders use a short
open arc through the origin on the circle centered at
$B=A_0$ of radius $1/\sqrt3$, omitting the origin itself.
All original sites have norm at most $1/\sqrt3$, so by
taking the arc sufficiently small each new distance to
an original or new site is below one. Each added site has
a good spoke to $B$. The finitely many allowed circles
centered at the eight other anchors meet the arc in only
finitely many points. Avoid these points and choose any
desired number of distinct new sites. Each contributes
exactly eight bad spokes. Thus the site bound is attained
at every order and $b=8(n-13)$ in this extension, proving
the assertion on the leading coefficient. $\square$

## Reproduction

With GCC C++20 and Python 3, assertions enabled:

~~~sh
g++ -std=c++20 -O3 turns.cpp -o turns
./turns | diff -u replay.txt -
python3 -IB example.py | diff -u example.txt -
~~~

The [example checker](example.py) extends the exact arithmetic
of 2305 by 24 concrete sites on the arc. It also checks the
pair-capacity arithmetic and the integer inequalities in (1).
