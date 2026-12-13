# Two nonstar diameter trees at order nineteen: weak gap without unit cuts

We give a seven-site obstruction with a three-parameter
exhaustion. The remaining twelve sites may include additional
diameter endpoints, and **all** palette values are allowed
for their distances to the seven and to one another. The
application is to two nonstar trees; there is no hull count
assumption.

## 1. Local theorem

Suppose nineteen distinct planar sites have diameter $D>1$
and all distances belong to
$$
 \lambda_1<\dots<\lambda_7<\lambda_8=1<D,
 \qquad \lambda_1>0,\qquad
 \lambda_{j+1}\le2\lambda_j\quad(1\le j\le7).
$$
Call distances below one low. Consider five sites in strictly
convex position, in cyclic order $W,N,R,S,Z$ up to reflection,
and two other sites $X,Y$. Require
$$
 \begin{aligned}
   WR=NS=RZ&=D,\qquad WS=NR=1,\\
   XW=XN=YR=YS&=1,\qquad ZN,ZS\le1,
 \end{aligned}
$$
and all other pairs among the seven low. In particular $WN,RS,WZ$
are low, $X,Y$ are mutually low and each has exactly its stated
unit supports among the five.

**Theorem 1.** This configuration is impossible.

There is no separate scale bound on $D$ here. Nor do we
require an active or inactive designation for any of the
twelve further sites.

### The three chords

Write $x=WN,\ y=RS,\ z=WZ$, all in $[1/128,1]$ since
$\lambda_1\ge1/128$. Reflect and place
$$
         W,N=(\mp x/2,0),\qquad R,S=(\pm y/2,h).
$$
Indeed $R,S$ are on the same side with interchanged distances
to $W,N$, forcing reflection and the indicated order. With
$F(v)=\sqrt{1-v^2/4}$,
$$
 h=F(x-y),\quad D^2=1+xy,\quad
 f=F(x),\quad g=F(y),\qquad
 X=(0,f),\quad Y=(0,h-g).
$$
The other circle choices for $X,Y$ are impossible by their
low distances to the opposite ends, since $h,f,g\ge\sqrt3/2$.
Set
$$
 a=(x+y)/2,\quad k=z^2/(2D^2),\quad s=(z/D)F(z/D),\quad
 (u,v)=(ak-hs,hk+as).
$$
Then $Z=W+(u,v)$. In fact the rotation at $R$ from $RW$ to
$RZ$ is clockwise in our frame by strict cyclic order; its
absolute angle is below $\pi/3$ by $z<D$, with cosine
$1-k$ and sine magnitude $s$.

The squared low slots tested in order are
$$
\begin{array}{c|l}
 WN,RS & x^2,\ y^2\\
 XY &(f+g-h)^2\\
 WY,XR & x^2/4+(h-g)^2,\ y^2/4+(h-f)^2\\
 WZ& z^2\\
 ZN,ZS & x^2+z^2-2xu,\ 1+z^2-(x-y)u-2hv\\
 ZX,ZY & 1+z^2-xu-2fv,\ |Z-Y|^2 .
\end{array}
$$
$NY=WY$ and $XS=XR$. If either optional slot $ZN,ZS$ can
be unit in an interval box, substitute a duplicate of $WN$
for that slot, relaxing the test regardless of the realized
value.

### Rank and population filters

The [checker](turns.cpp) adapts the interval primitives,
ordered-chain and missing-rank cell method of
[1832](../three-diameter-three-junction-mark-obstruction-1832/theorem.md)
to these different parameters and hypotheses. Here are the
details to verify the exhaustion, including both upper ranks.

Use closed intervals. A low squared slot must intersect
$[1/16384,1]$. Link strictly separated slot intervals in
increasing order. Eight linked vertices are impossible; if
the next lower endpoint is strictly above $4^j$ times the
previous upper endpoint, the rank increase must be at least
$j+1$. Propagate these lower bounds on rank differences;
an increase of at least seven in total is impossible.
The walk and bound tests only reject when such a witness
exists, not assuming every inequality has been detected.

For sufficiently small boxes greedily extract strictly
disjoint low intervals by earliest upper endpoint, taking
a next interval only if wholly above the previous one.
Eight reject. In any fixed realization these represent
distinct actual measured values. With seven or six disjoint
low intervals call their squared values, **together with
$1,D^2$**, known, thus nine or eight respectively. If fewer
than six or the first selected lower endpoint is nonpositive,
defer the population test. Its three anchors are $X,Y,Z$;
the four other measured sites are $W,N,R,S$.

* **Seven lows.** For each ordered pair of known values $b,c$
  as squared distances from $A=X,B=Y$ try both signs in
  $$
    A+q e\pm\sqrt{b-q^2}\,Je,\qquad
    d=AB,\quad e=(B-A)/d,\quad q=(d^2+b-c)/(2d),
  $$
  with $J$ a positive quarter-turn. The squared distances
  to $Z,W,N,R,S$ must each intersect at least one of the
  nine known intervals, allowing either upper rank. An
  ordered pair and sign supply at most one point in the
  fixed realization. Counting a repeated root twice is safe.
* **Six lows.** Only one squared low value is missing. For
  each cyclic reading $A,B,C$ of $X,Y,Z$ use the same
  formula with all ordered pairs among the eight known
  values. This covers every site with at least two known
  anchor distances: if $X,Y$ are both known use the first
  reading, and in either later reading require the remaining
  distance to $C$ missing. If just the squared distance $b$
  to $C$ is known, the distances to $A,B$ are missing and
  equal, giving instead
  $$
      C-qe\pm\sqrt{b-q^2}\,Je,\qquad q=(C-(A+B)/2)\cdot e
  $$
  by the perpendicular bisector. In both tests, among the
  seven squared distances to the measured sites, every
  forced missing distance and every distance failing to
  intersect any known interval must admit a common value
  in $[1/16384,1]$. This is only a necessary condition per
  site. Lastly allow one circumcenter without constraints
  for the all-missing case; three distinct collinear anchors
  admit none.

  Each noncircumcenter formula choice accounts for at most
  one point in a fixed realization, even if its interval box
  is wide. Keep boxes, merging a new box into an old one
  only if their enclosing axis-parallel rectangle has
  squared diagonal strictly below $1/16384$; replace the old
  box by that rectangle. Each merged rectangle thus has
  capacity at most one by the minimum separation. The
  running number of boxes plus the circumcenter allowance
  never decreases.
* In either case skip a formula choice with strictly negative
  radicand upper bound, allow both signs at equality, and
  defer testing on an anchor-base lower bound below $1/256$.
  Coordinate clipping to $[-2,2]$ is valid: each site is
  within $D\le\sqrt2$ of $W=(-x/2,0)$. A box is rejected
  by population only if its upper capacity falls below
  **twelve**. No pairwise low-distance restriction between
  those sites is made.

### Exhaustion and control

Use GCC C++20 with assertions:
```sh
g++ -std=c++20 -O3 turns.cpp -o turns
./turns | diff -u replay.txt -
```

The search bisects all three coordinates of $[1/128,1]^3$
at every subdivision, both halves closed, from depth zero
to at most twenty. Use the seven-known-low population test
from depth eight and the six-known-low test from depth ten.
Interval endpoints use units of $2^{-34}$, products use
signed 128-bit arithmetic with outward shifts, reciprocals
of positive intervals round out, and square roots use a
floating seed corrected by integer comparisons. Squaring
and square roots clip negative lower bounds to zero only
for nonnegative quantities or on the real domain. Assertions
bound stored endpoints and verify no open leaves.

For a measured control take $x=y=z=1/2$. The resulting
seven-point placement has seven low lengths; in increasing
order they lie in
$$
 (.251,.253),\quad\{.5\},\quad(.697,.698),\quad(.783,.784),
 \quad(.909,.910),\quad(.936,.937),\quad(.941,.942).
$$
These follow directly by substitution with $h=1$,
$f=g=\sqrt{15}/4$, $k=1/10$, $s=\sqrt{19}/10$
(use $3.87298<\sqrt{15}<3.87299$, $4.35889<\sqrt{19}<4.35890$).
Thus the rank data alone need not contradict a local
placement. The checker confirms this point passes the
initial filter but cannot host the twelve auxiliaries.
The complete [replay](replay.txt) records 19627 bound,
253426 chain, 29358 rank-gap and 29691 population leaves,
with zero open. This proves Theorem 1.

## 2. Application to two nonstar trees

**Theorem 2.** Suppose nineteen distinct planar sites have
diameter graph consisting, apart from isolates, of two
trees each of graph diameter at least three edges. Normalize
the second-largest distance to one. Suppose no two isolates
are at distance one and the minimum distance is at least
$$
                   w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Then two distinct distances each occur on at most nineteen
unordered pairs.

**Proof.** Assume otherwise. The diameter is rare since
its graph is a forest, so every other length has at least
twenty pairs. There are nine lengths by the
[order-nineteen reduction through 1016](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/notes/Fathom-proof-batch-2026-12-11-1016utc.md),
and the ratios through one obey Theorem 1 by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).

Use [1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md)
and [1867](../second-distance-occupancy-defect-1867/theorem.md)
on the **original** active sites (diameter endpoints). Write
$a$ for their number. In a half-period of the diameter list
there are two simultaneous jumps between the components.
Each carries two opposite ordinary sides from corresponding
coordinates, and at most two marks (active unit pairs)
on crossed legs. Remove the $u$ strictly intermediate
diameter mates in fans for the purpose of describing the
word; these are leaves. Both components reduce to paths
of at least three edges: the nonleaves stay connected,
retain degree two and number at least two in each.
Restoring the intermediate leaves only repeats single
advances within a fan, not altering any simultaneous
jump. The other possible marks come one per change of
single-step type. In the two path runs there are
$a-u-6$ such changes altogether (a path on $k$ retained
sites contributes $k-3$). Thus the original mark count is
$$
                      e=a-u-2-b,\qquad b\ge0 ,
$$
where $b$ counts unused candidate positions, including
every absent crossed leg. The four ordinary sides are
low, since their endpoints are in different components
and are not crossed-leg pairs: the two terminal diameter
edges of either retained path are disjoint. A pair of
mates of one pivot in either component has low distance
as well. Both mates are on the same side of a diameter
of the other component by crossing of disjoint diameter
chords. A unit or diameter between the mates would force
the cross-component diagonals to have sum greater than
two, impossible.

The active unit disks have intersection with interior.
Indeed from two terminal diameter edges of one path and
an edge of the other take three disjoint diameters. The
three consecutive projective gaps have sum $\pi$; for
each gap $\theta$ exchanging the heads bounds
$2D\cos(\theta/2)$ by $D+1$ (two further diameters would
give a cycle) and for the two cross-component gaps by two.
In particular $D<\sqrt2$ since otherwise those two gaps
alone would total at least $\pi$. The center of an active
bounding box is then strictly within one of all centers.

Consequently by [2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
the unit boundary arcs are those of the retained centers
in cyclic order, with just two tight centers at each
junction. An isolate is unsupported, single or double
according to its number of active unit neighbors. Each
double selects one transition, at most one double per
transition. Other than the four ordinary sides every
transition joins mates at a common pivot. If their
distance is $x<1$, their unit intersection on the pivot
side has distance
$$
            \sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}<w
$$
from the pivot by strict increase with $x$. The other
intersection misses the pivot disk. Hence no such
transition is selected, also at minimum equal to $w$.

Write $i$ for unsupported isolates and $j\le4$ for
doubles. As no two isolates have unit distance, the
unit count satisfies
$$
      20\le e+19-a-i+j,\qquad j\ge3+u+i+b .
$$
Thus some simultaneous jump has **both** crossed legs
marked and **both** opposite ordinary sides selected.
Indeed if $j=3$, all legs are marked and one jump has
both selections. If $j=4$, at most one mark is missing
in total, so some jump has both legs.

Take this jump on the original list. On its arriving
terminal edge in the first component, name the leaf $W$
and its pivot $R$. By a half-period flip if necessary,
put the leaf in the first coordinate. Locally the
successive oriented diameters are
$$
                         (Z,R),\quad(W,R),\quad(N,S).
$$
Here $Z$ is the **immediately previous mate** of $R$;
it could be a restored leaf and need not itself have a
visible arc. The predecessor must exist with that fixed
coordinate since $W$ is the terminal leaf of a run
of positive length. This description covers either jump
by taking as first component whichever ends at the jump.
In cyclic order we have $W,N,R,S,Z$ up to reflection,
because the advancing coordinate puts $Z,W,N$ successively
and the other puts $R,S$ successively. All are distinct;
$WZ$ is low by the common pivot and $ZN,ZS\le1$ by the
component separation. The full crossed legs give
$WS=NR=1$.

Let $X,Y$ be the actual doubles at $WN,RS$. Their other
active distances, including to $Z$, are low by exact
two-support visibility, and $XY$ is low by no cuts.
Thus all seven measured roles of Theorem 1 hold.
The remaining twelve are precisely the other $a-5$
original actives and $19-a-2$ other isolates, including
any omitted leaves not among the five. They have the
original minimum separation and every distance to the
seven is in the original low, unit, diameter palette.
No one must be discarded for being diametrically joined
to a measured letter or another auxiliary site. This
contradicts Theorem 1. $\square$
