# One selected side at a fully marked jump beside a marked three-edge run

## 1. Local obstruction

Suppose nineteen distinct planar sites have diameter $D>1$ and
all distances lie in a palette
$$
  \lambda_1<\cdots<\lambda_7<\lambda_8=1<D,\qquad
  \lambda_1>0,\qquad \lambda_{j+1}\le2\lambda_j\quad(1\le j\le7).
$$
Call distances below one low. Use six sites in strictly convex
position in cyclic order $W,N,V,R,S,Z$ up to reflection, and
a seventh $X$. Suppose
$$
       WR=RZ=ZV=NS=D,\qquad WS=NR=WV=1.
$$
In addition suppose that **either**
$$
       XW=XN=1 \quad(\text{mode 0}),\qquad\text{or}\qquad
       XR=XS=1 \quad(\text{mode 1}).
$$
Require **all other pairs among the seven to be low**, including
$ZN,ZS,VN,VS$. There is no separate upper bound on $D$ and no
condition on the other twelve sites beyond the palette and
distinctness. Even diameter contacts are allowed for those twelve.

**Theorem.** This configuration is impossible in either mode.

### Coordinates and measured slots

Write $x=WN,\ y=RS,\ z=WZ$. Each is in $[1/128,1]$ by the
ratios. The swapped distances of $R,S$ to $W,N$ and their
common side of the line $WN$ force reflection, so write
$$
 \begin{gathered}
 W,N=(\mp x/2,0),\quad R,S=(\pm y/2,h),\qquad
 F(v)=\sqrt{1-v^2/4},\quad h=F(x-y),\quad D^2=1+xy,\\
 f=F(x),\quad g=F(y),\qquad
 X=(0,f)\ \text{in mode 0},\qquad X=(0,h-g)\ \text{in mode 1}.
 \end{gathered}
$$
The alternate choices for $X$ are ruled out by its low
distances to the other row since $h,f,g\ge\sqrt3/2$.

With $J$ a positive quarter-turn put
$$
 \begin{aligned}
 a&=(x+y)/2,\quad k=z/(2D^2),\quad s=F(z/D)/D,\\
 e&=(ak-hs,hk+as),\quad (u,v)=ze,\quad Z=W+ze,\\
 q_0&=(z^2-xy)/(2z),\qquad V=W+q_0e-\sqrt{1-q_0^2}\,Je .
 \end{aligned}
$$
Indeed the vector $RZ$ is the clockwise rotation of $RW$
through an absolute angle below $\pi/3$, with cosine
$1-z^2/(2D^2)$ and sine magnitude $(z/D)F(z/D)$.
Thus $e$ is the unit vector from $W$ toward $Z$.
The conditions $WV=1,VZ=D$ prescribe the projection $q_0$
and the order $W,V,Z$ prescribes the negative sign.
Intervals outside $[-1,1]$ for $q_0$ are rejected; intersect
with that domain otherwise.

The [checker](turns.cpp) uses the variable **T** for $V$
and **S0** for the site $S$. The eleven squared low slots
are as follows:
$$
\begin{array}{c|l}
 WN,RS,WZ& x^2,\ y^2,\ z^2\\
 XR=XS\ \text{or}\ XW=XN
    &y^2/4+(h-f)^2\ \text{or}\ x^2/4+(h-g)^2\ \text{respectively}\\
 XZ,XV& |X-Z|^2,\ |X-V|^2\\
 ZN,ZS& x^2+z^2-2xu,\quad 1+z^2-(x-y)u-2hv\\
 VN,VS,VR& |V-N|^2,\ |V-S|^2,\ |V-R|^2 .
\end{array}
$$
The second row lists precisely the *unselected* opposite
contacts, in order of mode 0 then mode 1.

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
defer the population test. Its three anchors are $X,V,Z$;
the four other measured sites are $W,N,R,S$.

* **Seven lows.** For each ordered pair of known values $b,c$
  as squared distances from $A=X,B=V$ try both signs in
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
  each cyclic reading $A,B,C$ of $X,V,Z$ use the same
  formula with all ordered pairs among the eight known
  values. This covers every site with at least two known
  anchor distances: if $X,V$ are both known use the first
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

For a control, at $x=y=z=1/2$ the checker checks strict
convex order, that all four required diameters and five
required units are enclosed, that the other distances lie
in the low band, and that the chain test rejects this
placement (in both modes). The complete [replay](replay.txt)
has zero open boxes in each mode, proving the theorem.

## 2. Terminal interpretation in a weak-gap forest

Consider a hypothetical order-nineteen counterexample to
the two-rare-distance assertion, with diameter graph a
forest having at least three nontrivial components. Normalize
the second distance to one. Suppose no two diameter isolates
are at unit distance and
$$
       m\ge w=\sqrt{D^2-1/4}-\sqrt3/2
$$
for the minimum distance $m$. The diameter is rare by
acyclicity; all other distances have at least twenty pairs.
The [order-nineteen reduction through 1016](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/notes/Fathom-proof-batch-2026-12-11-1016utc.md)
gives nine distances and [1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
gives the ratios used here.

Use the original rolling diameter list of
[1867](../second-distance-occupancy-defect-1867/theorem.md)
and [1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md).
Each component occupies one block per half-period. A simultaneous
step joins consecutive blocks; the ordinary sides are the
pairs in corresponding coordinates. Call this step full when
both crossed legs have length one. A side is selected when
an actual isolate has unit distances to both of its ends.

**Corollary.** Consider an end of a tree of graph diameter at
least three, with terminal leaf $W$ and its neighbor $R$.
Suppose $R$ has degree two and the first change of single-step
type inwards is marked. At the simultaneous step here, if
it is full, **neither** ordinary side can be selected.

To see this, read toward this end, reversing the direction and
exchanging coordinates if needed. The actual list locally is
$$
     (Z,V),\quad (Z,R),\quad (W,R),\quad (N,S).
$$
Indeed $Z$ is the only other mate of $R$. It is a nonleaf,
since the component is not a two-edge path; the preceding
single step therefore changes the mate of $Z$, using its
actual immediately preceding mate $V$. That mate can itself
be an intermediate leaf in a fan; do not substitute an outer
mate. The first mark is precisely $WV=1$, and fullness gives
$WS=NR=1$. The same reading applies at either terminal and at
the cyclic wrap. The cyclic order of $Z,W,N$ and $R,S$ is
$W,N,R,S,Z$ from the advancing coordinates; $ZV$ crosses
both $WR$ and $NS$, placing $V$ between $N$ and $R$.

There are no other unit pairs between the two components:
by the mark rule a cross-component unit can only be a crossed
leg at a simultaneous step, and these blocks meet only once
per half-period with at least three blocks. In particular
$WN,RS,ZN,ZS,VN,VS$ are all low. Also $WZ,VR$ are low:
each such pair of mates of one pivot is on the same side of a
diameter of another component by crossing with the two
spokes. A chord at least one would force cross-component
diagonals of sum greater than two.

The active unit disks have interior intersection. For example,
three diameters from different components give three projective
direction gaps summing to $\pi$, each at least $2\arccos(1/D)$
by exchanging heads of vectors with directions that gap apart
and using cross distances at most one. Thus $D\le2/\sqrt3$,
and an active bounding box center lies within $D/\sqrt2<1$ of
all actives. By [2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
a double support has just its two tight centers. Any selected
side therefore gives $X$ with exactly the required contacts.
The other twelve sites, including all other actives or
insertions, have the original palette to all seven. The
theorem excludes either selection.

The local corollary does not itself need the weak-gap
inequality nor the exclusion of unit pairs of isolates;
these are the regime of interest for subsequent counting.
It is not an all-forest rarity conclusion.
