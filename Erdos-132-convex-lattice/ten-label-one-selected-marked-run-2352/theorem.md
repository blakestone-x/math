# Ten labels: one selected side beside a marked three-edge run

Suppose a planar set has diameter $1<D\le2/\sqrt3$ and
minimum separation at least $w=\sqrt{D^2-1/4}-\sqrt3/2$.
Suppose all distances lie in
$$
             0<\lambda_1<\cdots<\lambda_8<\lambda_9=1<D,
 \qquad \lambda_{i+1}\le2\lambda_i\quad(1\le i\le8).
$$
A low distance is one below one.

**Local theorem.** Six sites in strictly convex position
in order $W,N,V,R,S,Z$ up to reversal and a seventh site $X$
cannot satisfy the following conditions in the presence of
at least fourteen further distinct sites:
$$
          WR=RZ=ZV=NS=D,\qquad WS=NR=WV=1,
$$
and either
$$
                 XW=XN=1\quad\text{or}\quad XR=XS=1,
$$
where all remaining pairs among the seven are low, and
the fourteen further sites each have low distance to $X$.
Their distances to the six convex sites and to one another
are unrestricted within the original palette and separation.

This extends the low-label count of
[2309 §1](../three-diameter-one-selected-full-jump-obstruction-2309/theorem.md)
from seven to eight, with additional scale, separation and
population hypotheses. The interval method is adapted from
[2341](../ten-label-full-diameter-jump-obstruction-2341/theorem.md)
but uses a different measured configuration.

## 1. Proof and chart

Take mode 0 for $XW=XN=1$, mode 1 for $XR=XS=1$. Put
$x=WN,y=RS,z=WZ$, $F(b)=\sqrt{1-b^2/4}$,
$f=F(x), g=F(y), h=F(x-y), a=(x+y)/2$. Choose the prescribed
order counterclockwise. By the swapped $D,1$ distances to
$W,N$, the two opposite points have opposite projections and
equal positive heights, hence
$$
 W,N=(\mp x/2,0),\qquad R,S=(\pm y/2,h),\qquad D^2=1+xy.
$$
The two modes give respectively $X=(0,f)$ and $X=(0,h-g)$;
the other circle intersections miss the opposite unit disks
since $f,g,h\ge\sqrt3/2$.

With $J$ a positive quarter-turn put
$$
 k=\frac{z}{2D^2},\qquad s=\frac{F(z/D)}D,\qquad
 e=(ak-hs,hk+as),\qquad Z=W+ze .
$$
Indeed $RZ$ turns clockwise from $RW$ by
$2\arcsin(z/(2D))<\pi/3$, by the sign of $R,Z,W$.
Thus $e$ is the unit direction $W$ to $Z$. Next
$$
             q=\frac{z^2-xy}{2z},\qquad
             V=W+qe-\sqrt{1-q^2}\,Je .
$$
The projection is prescribed by $WV=1,VZ=D$, and
$W,V,Z$ are counterclockwise, fixing the negative sign.
Clip $q$ to $[-1,1]$, rejecting a disjoint interval.

The [verifier](verify.cpp) calls $V$ by the name T and $S$
by S0. Its eleven measured low slots are the squares of
$$
 WN,\ RS,\ WZ,\ (XR\text{ or }XW),\ XZ,\ XV,\ ZN,\ ZS,\
 VN,\ VS,\ VR .
$$
The parenthesis uses mode 0 or 1 respectively; the other
distance to that pair has the same value. In particular
$ZN^2=x^2+z^2-2xze_x$ and
$ZS^2=1+z^2-(x-y)ze_x-2hze_y$. These low slots must meet
the minimum bound as well as the palette.

Cover $[1/256,1]^3$ in $x,y,z$, bisecting all three coordinates
with shared endpoints, through depth 14. The domain follows
from the eight ratio steps to one. Reject $3xy>1$ or a slot
strictly below $w^2$ by interval bounds. Apply the squared
stabbing test of 2341 §2 to the eleven intervals. Clip each
to $[1/65536,1]$ (empty is impossible), and visit in ascending
upper-end order. If the last stab is at least the next lower
endpoint the interval is already covered. Otherwise insert
its upper endpoint $b$ on the first stab, or $\min(4c,b)$
after last stab $c$, repeating for bridges. Reject a ninth
stab, or $4^{9-j}c<1$ after $j$ stabs. This allows unused
low labels and a mandatory final step to one. Inductively
the $j$-th stab dominates $\lambda_j^2$: an interval still
requiring a stab must use a later rank, so the next squared
label is bounded both by $b$ and by four times the last stab.
No equality or endpoint-sharing case is rejected.

## 2. Auxiliary population

From depth eight take $k$ disjoint measured intervals by
earliest upper endpoint, always requiring strict separation
from the previous one. More than eight is impossible.

* For $k=8$ at depths 8 through 12 those intervals enclose
  the eight distinct low squares, so with $1,D^2$ there are
  ten squared-rank intervals. Take every ordered pair
  $l,r$ of these ten as squared distances to $W,N$.
  An auxiliary has abscissa $a_0=(l-r)/(2x)$ and squared
  ordinate $l-(a_0+x/2)^2$. Reject a strictly negative
  upper bound, retain zero when uncertain, and use both
  signs (even at a tangency). Each other squared distance
  to the seven must meet a rank interval. The checker
  even allows a high rank to $X$ in this test. Each
  surviving pair and sign accommodates at most one site
  because for the true labeled ranks it gives fixed
  coordinates. Fewer than fourteen excludes the primary box.
* Otherwise apply the following independent rectangular
  cover from depth 10 for $k\ge7$ and depth 12 for $k<7$.
  Begin at $[-2,2]^2$, sufficient since every auxiliary
  is within $D$ of $W$ and $x\le1$. Set $m_0^2$ equal to
  the larger of $1/65536$ and the lower bound on $w^2$.
  For a candidate square calculate all seven squared
  distances. Reject any disjoint from $[m_0^2,D^2]$
  using outward endpoints. Add the distance square to
  $X$ to the low slots, and any others forced low (neither
  upper rank can be used). Re-run the same stabbing test.
  Bisect surviving squares in both dimensions unless
  accounted for as follows.
* Any rectangle of diagonal strictly less than $m_0$ can
  contain at most one additional site. Merge a small square
  into an existing such rectangle only if their combined
  bounding rectangle still satisfies this strict test.
  Otherwise start a new rectangle if the square side is
  strictly below $m_0/16$; larger squares are subdivided
  further. Consequently the union still covers every
  feasible auxiliary location, with capacity at most one
  per rectangle even for overlapping rectangles. Reaching
  fourteen rectangles or exceeding 50,000 visits is
  inconclusive and returns to primary subdivision, not
  exclusion. Only a complete cover of capacity below
  fourteen excludes.

As in 2341, signed integer endpoints are in units of $2^{-34}$.
Sums and differences are exact subject to magnitude below
$2^{61}$. Products take all four extrema using signed
128-bit intermediates and C++20 signed shifts rounding
outwards. Positive reciprocals use integer quotients with
a one-unit enlargement above; square roots use floating
seeds corrected by exact integer squares down and up, with
one-unit enlargement above. Square and root lower bounds
clip at zero. No exclusion relies on a floating seed's
accuracy. The rectangle tests use 128-bit squared diagonals
and exact checked bisections.

Run with assertions:

    g++ -std=c++20 -O3 verify.cpp -o verify
    ./verify | diff -u replay.txt -

The [replay](replay.txt) shows zero open terminal boxes in
both modes. The auxiliary counters include internal nodes,
not just terminal exclusions. This proves the local theorem.

## 3. Consequence for actual ends of diameter trees

Suppose $n\ge21$, the same palette and minimum hypotheses
hold, the diameter graph is a forest with at least three
nontrivial components, and no two diameter isolates are at
unit distance. One diameter per component gives $D\le2/\sqrt3$
by the swapped-vector test in
[2342](../ten-label-two-component-diameter-forest-reduction-2342/theorem.md),
which also gives the local exclusion of a full twice-selected
jump incident to a block of at least two edges. We use
the rolling order and marks of
[1867](../second-distance-occupancy-defect-1867/theorem.md)
and [1964](../diameter-matching-support-budget-1964/theorem.md).
At a jump, full means both crossed legs are unit; a side
is selected by an isolate supported at both its ends.
A double has only those two active unit supports by
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md):
the bounding-box center witnesses interior of the active
unit-disk intersection since $D<\sqrt2$.

At a tree of graph diameter $t\ge3$ in edges, suppose an
incident jump is full with one selected side. Read toward
the jump, exchanging rows as necessary. If there is no
intermediate mate inserted at the terminal pivot, the
successive **original** entries end in
$$
                (Z,V),\ (Z,R),\ (W,R),\ (N,S).
$$
Here $V$ may be a restored mate at $Z$. If the first
switch inward is marked then $WV=1$. The crossed legs
$WS,NR$ are both unit and no other units among the six
are possible: the two blocks meet only once, and inside
the marked three-edge path only its end-to-end pair can
be an internal mark. These letters have precisely the
convex order and diameter edges of §1. The selected side
provides $X$ in the required mode; its distances to all
remaining sites are low by the double-support rule and no
cuts. Choose any fourteen of those $n-7$ sites. This
contradicts the local theorem.

Consequently each such end needs a terminal insertion
or an absent switch mark. More explicitly, let $f_s$
count these ends at component $s$, $t_s$ its graph diameter,
$u$ the total number of inserted leaves (strictly intermediate
mates) and $b$ the total number of absent internal marks.
Then
$$
       \sum_{t_s=3}\min(1,f_s)+\sum_{t_s\ge4}f_s\le u+b .
$$
Terminal pivots are distinct and a missing switch can serve
both ends only when $t_s=3$. This gives no charge at a
two-edge star, no exclusion for a one-leg jump with two
selections, and no bound for a chain of single edges.