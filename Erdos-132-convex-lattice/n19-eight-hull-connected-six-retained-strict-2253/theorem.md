# A connected active octagon with six retained sites: the strict minimum gap

**Theorem.** Consider nineteen distinct planar points with exactly
eight strict convex-hull vertices, each a diameter endpoint, and
exactly nine distinct distances. Suppose the diameter graph on the
eight endpoints is a tree of graph diameter five, equivalently a
connected diameter tree with six retained sites as defined below.
Normalize the second-largest length to one. If $D$ is the diameter
and $m$ the minimum, assume
$$
                  m<w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Then two distinct realized lengths each occur on at most nineteen
unordered pairs.

This computer-assisted proof concerns just the six-retained case,
not seven or eight retained sites. It needs no center-count bound
from a larger hull.

## 1. Order and support

Suppose otherwise. The diameter occurs seven times, so every other
length occurs at least twenty times. Put
$p=D^2-1,\ \sigma=D-1$, so $p=w^2+\sqrt3w$. By
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
the eight squared lengths through one ascend by factors at most
four. Thus $m\ge1/128$ and $p>m^2+\sqrt3m>1/75$.
Call the eight diameter endpoints active, their unit pairs marks,
and write $e$ for the number of marks. By
[1411](../n19-h8-at-least-four-second-pairs-1411/theorem.md),
$e\ge4$.

Use the order tests of
[2248 §1](../n19-eight-hull-connected-weak-gap-2248/theorem.md)
and the positive-arc argument at the start of its §2, both **before**
using the weak gap there. To specify the inputs:

* At each pivot discard the strictly intermediate members of its
  fan of diameter mates, ordered cyclically starting after the
  pivot. This discards only leaves. The retained cyclic list $W$
  here has six vertices inducing a path $P_0,\ldots,P_5$ (path
  order). The four internal pivots give the four seam gaps of $W$,
  each joining two retained mates. Each span is below one.
  The other two gaps are ordinary. The finite tests give $e\le5$.
* Every inactive point is within one of every point. Two inactive
  sites cannot attain one since neither is a strict hull vertex.
  A unit neighbor of an inactive site is a support. In the
  intersection of the active unit disks the discarded disks are
  strict, and every retained disk contributes a positive arc in
  cyclic order, with no triple contacts. Indeed the positive-arc
  test uses $D(D-1)<1$, supplied already by three disjoint
  diameters as in 2248 §1, and strict interior feasibility from
  the midpoint of two inactive sites.
* Thus of the **eleven** inactive sites, those with supports form
  a set $B$ of size $b=11-i$, where $i$ counts the unsupported
  sites $I$. Each double (site with two supports) selects a
  distinct gap of $W$. If $j$ is their number,
  $$
                  20\le e+11-i+j,\qquad j\le6.
  $$
  In particular **$i\le2$**. At least $7-e$ seams are selected.
  For such a seam $UV$ of length $z$, with common mate $P$ and
  double $X$, the perpendicular bisector gives
  $$
              PX=F(z)=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}.
  $$
  The other intersection misses the unit disk centered at $P$.
  The function $F$ is strictly increasing for $0<z\le1$, so
  $\sigma<F(z)<w$.

## 2. A scale gain from the two discarded sites

Write $c=\arccos(1/D)$, $d=\arccos((1+1/D)/2)$.
We claim
$$
                    4d+2c+2m/D\le\pi.                         \tag{1}
$$
The cyclic order, up to direction and starting point, is
$P_0,P_2,P_4,P_1,P_3,P_5$, equivalently the two rows of a
crossing diameter path (also immediate on the six masks of §5).
Orient each path edge from even to odd index. The vectors in path
order turn strictly in one sense, sweeping less than a half-turn.
Indeed each step moves one endpoint forward in cyclic order;
appending the chords $P_1P_5,P_1P_0$ in the indicated directions
completes the half-turn, since all intermediate vectors are on
the same angular side of the first, by signed heights over
$P_0P_1$. Denote the four turn sizes at the pivots by
$\theta_1,\ldots,\theta_4$. The supplementary gap is at least
$2c$: take the first vector and the negative of the last and
exchange heads in their sum. The two resulting chords are at
most one each, since no further edge of the induced path is
present.

Let $k_j$ be the number of discarded mates at $P_j$.
To bound $\theta_1+\theta_2$, consider the common diameter
$P_1P_2$ and its two neighboring arms. On each fan choose the
other arm nearest to this common diameter, in the **original**
fan. These two chosen diameters are disjoint; otherwise there
is a triangle. Orient them toward the direction of the common
diameter, reversing both if needed. Their angle is at most
$\theta_1+\theta_2-(k_1+k_2)m/D$ by the angular triangle
inequality: each skipped fan subinterval has chord at least $m$
and angle at least $m/D$. Here the fan is on a short arc since
all its mate chords are at most one. Exchanging heads, the sum of
the oriented vectors has norm at most $D+1$, as two more
diameters would give a four-cycle. Hence their angle is at least
$2d$. Use the same argument at $P_3P_4$ and sum, noting
$\sum k_j=2$, to obtain (1).

This gives $D<1.265$. Indeed at $D=253/200$ one has
$2(453/506)^2-1<\sqrt{1-(200/253)^2}$, i.e.
$\cos(2d)<\sin c$, and $c,d$ increase. If $m\ge\sigma$, then
**$D<1.2$**: at $D=6/5$ one has $d>.410,\ c>.585$ (use the
cosine polynomial through degree six as lower bound), and
$4(.410)+2(.585)+1/3>22/7$; $2\sigma/D$ is increasing.

## 3. Excluding $m<\sigma$ by angular cells

Suppose $m<\sigma$. No active-inactive pair attains $m$, by
comparison with a diameter mate. Active minimum pairs must be
sibling leaves: every mate of one would be at distance $>1$
from the other and conversely, so they have identical nonempty
mate sets, necessarily singletons. Within a sibling class only
successive leaves along the short arc can attain the minimum.
Since at most one leaf of each class is retained, there are at
most two active minimum pairs in total.

Choose a support $U$ at each $X\in B$. The unit vector
$N_X=X-U$ strictly exposes $X$ among inactive sites:
$N_X\cdot(X-Z)\ge |X-Z|^2/2$ for any such $Z$.
On a minimum circle about any inactive point the rays of
neighbors are separated by at least $60^\circ$. No $X\in B$
has three minimum neighbors in $B$: if there are three, their
rays from $X$ lie in the open semicircle about $-N_X$. Lift
them in order to $0,\alpha,\lambda$ in degrees, so
$60\le\alpha\le\lambda-60$ and $\lambda<180$. Then $-N_X$
lies strictly between $\lambda-90$ and $90$, while the middle
neighbor's normal lies strictly between $\alpha/2$ and
$(\alpha+\lambda)/2$, by exposure against the other two.
Those two directions differ by less than $60$ degrees.
Consequently the middle normal and $N_X$ differ in norm by
more than $\sqrt3$, impossible since the supports are at most
$D$ apart and $D+m<1.53$. Thus there are at most $b$ minimum
pairs inside $B$.

Each $Y\in I$ has at most three minimum neighbors in $B$.
For any such neighbor $X=Y+m e_X$, with its chosen support $U$,
the direction of $Y-U$ lies in the **closed** nearest-ray cell
of $e_X$ among these rays: indeed
$|Y+m e_X-U|^2=1$ maximizes that expression over all the rays.
All these support directions lie in a common arc shorter than
$120^\circ$. To see this, $|Y-U|\ge1-m$ and
$D<1.265<\sqrt3(1-.265)<\sqrt3(1-m)$. The cosine law gives
pairwise angular distances below $120^\circ$ (two radii of
length at least $1-m$ at angle at least $120^\circ$ would give
distance at least $\sqrt3(1-m)$). Unwrap around any one of them:
the extreme lifts differ by less than $240^\circ$, hence by
less than $120^\circ$ by the pairwise bound. With at least
four neighbor rays every closed cell has width at least
$60^\circ$, the half-sum of two consecutive gaps. An arc
meeting four distinct cells traverses two whole cells even if
it starts and ends at shared boundaries. Thus repeated supports
and boundary ties cannot give four neighbors.

It follows that the minimum multiplicity is at most
$$
                 2+b+3i+\binom i2\le18
$$
by $b=11-i,\ i\le2$, a contradiction.

## 4. A single short level when $\sigma\le m<w$

Call a pair short if its length is at most $w$. We have
$w<2\sigma/\sqrt3\le 2m/\sqrt3$ by substitution into
$w^2+\sqrt3w=2\sigma+\sigma^2$.

* By [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md),
  just its local active comparison before the sibling hypothesis,
  only sibling leaves can give active short pairs in a diameter
  forest at $D<5/4$. Two steps on a sibling arc give at least
  $\sqrt3m>w$ by sine addition, since each step subtends at most
  $\pi/3$. Again there are at most two active short pairs.
* For an active $P$ with mate $U$ and an inactive $X$ with
  $PX=x\le w$, the angle at $P$ satisfies
  $$
       \cos\angle UPX\ \ge\ \frac{p+x^2}{2Dx}
           \ \ge\ \frac{\sqrt3+2w}{2D}>\sqrt3/2,
  $$
  using $w<\sqrt p$ and $w>\sigma$. Three such neighbors would
  give two rays separated by at most $30^\circ$, hence a pair
  with squared length at most
  $(w-m)^2+4w^2\sin^2(15^\circ)<m^2$. Thus at most sixteen
  short pairs are mixed.
* Among inactive sites the straight-line short graph is plane:
  crossing diagonals would include a diagonal of length at
  least $\sqrt2m$ by an angle of at least $90^\circ$ in the
  quadrilateral. No edge passes through a third site either.
  Since all $B$ are strictly exposed among the eleven sites by
  their normals, triangulation gives at most $30-b$ edges.

The total is at most $2+16+30-b\le39$. Two different short
lengths would require forty pairs. Thus only $m$ is short.
All selected seams have one common span $z$ with $F(z)=m$;
in particular the endpoint $m=\sigma$ is now excluded too.

## 5. Exhaustive necessary charts

Run in this directory using Python 3 with the standard library:

~~~sh
python3 -IB verify.py | cmp - replay.txt
~~~

The [checker](verify.py) uses the same squared-distance completion
and rank bounds as
[2236 §4](../n19-h8-two-components-five-strict-profiles-2236/theorem.md).
We detail the scope and seed choices. Label the eight active
vertices $0,\ldots,7$ in cyclic order.

1. Generate all increasing lists of seven diameter chords,
   covering and connecting the eight vertices, requiring each
   disjoint pair to cross by strict diagonal sums. Retain just the
   lexicographically first list under rotations and reflections.
   Keep the six-retained case by the original fan test. Generate
   all mark sets of size at least four on the remaining chords:
   a disjoint noncrossing mark and diameter require both diagonals
   to be diameters, and two disjoint noncrossing marks require
   at least one, again by strict diagonal sums.
2. On each mask choose **any** $7-e$ of the four seam gaps as a
   list $S$ of selected seams. All choices are tested; in a real
   configuration take a subset of the selected seams of that
   size, ignoring any extras. No ordinary-gap contacts are needed.
   There are six diameter lists, each with five four-mark sets and
   one five-mark set, making $6(5\cdot4+6)=156$ charts.
3. Seed all diameter and mark squared lengths with $1+p$ and
   $1$, respectively, and each chord in $S$ with $z^2$. Unless
   calibrated below the two real parameters are $p$ and the
   linear length $z$.
4. **Calibration.** If adjacent degree-two pivots have both
   spans in $S$ and the other two ends form a mark, the
   three-edge path has equal turns $\theta$ with
   $z=2D\sin(\theta/2)$. By adding the alternating vectors,
   its squared end chord is $D^2(2\cos\theta-1)^2$.
   Thus $p=2z^2-z^4/D^2$ and
   $$
                       z^2=D(D-1)=pD/(D+1)                      \tag{2}
   $$
   since $z<1<D$. The same identity holds for any such
   three-edge crossing path with equal spans below one,
   independently of extra mates. In calibrated charts we may
   spend the second parameter on the linear length of any
   unseeded active pair. We do so if this increases the number
   of active lengths computable by four-point completion, choosing
   maximum coverage and breaking ties by pair order.
5. **One reflection seed.** In the list
   $$
   \begin{array}{c|rrrrrrr}
      D&03&04&05&15&25&26&37\\
      M&14&16&27&36&47\\
      S&56&07
   \end{array}
   $$
   reflect across the perpendicular bisector of $23$, writing
   two letters also for the length. This swaps $6$ and $7$:
   $26=37=D,\ 36=27=1$ and both lie on the same side of
   the line $23$ (the directed base is reversed). It next
   swaps $5$ and $0$, since $52=03=D,\ 56=07=z$ and $5,0$
   are on opposite sides of the respective directed bases
   $26,37$ by cyclic order. It then swaps $1$ and $4$, since
   $15=04=D,\ 16=47=1$ and $1,4$ are on opposite sides of
   $56,07$ respectively. These side tests resolve both-circle
   intersection ambiguities. Hence $01=45$, necessarily below
   one. The path $1,5,0,4$ has end chord $14=1$, so by the
   same computation both $01^2$ and $45^2$ equal $D(D-1)$.
   The checker needs to seed only $01$ by this formula; $z$
   remains free as second parameter.

For squared base $t$ and squared distances $x,y$ and $u,v$ from
two other vertices to its ordered ends, put
$G(x,y)=\sqrt{4tx-(t+x-y)^2}$. The unknown squared distance is
$$
              \frac{(x-y-u+v)^2+(G(x,y)\pm G(u,v))^2}{4t}
$$
by projection and signed heights. Use plus precisely when the
unknown edge crosses the base in cyclic order. A deterministic
cost rule chooses among available formulas; it does not exclude
anything. Extra formulas intersect only enclosures of the same
edge. Some charts need only a subset of the 28 active lengths.
For each $UV\in S$ with pivot $P$ and double $X$, include also
each computable squared low distance to any other active $Y$
outside $\{P,U,V\}$:
$$
       XY^2=PY^2+m^2+\frac{m}{\sqrt{D^2-z^2/4}}
                 \big((UY^2+VY^2)/2-PY^2-D^2\big),
$$
by expanding along the ray from $P$ to the midpoint of $UV$.
It is low (below one) since $X$ has only the two supports.

## 6. Exact exclusions

Use the closed ranges $1/75\le p\le .441$ and
$1/128\le z\le1$ or the same linear range for the extra free
chord. Section 2 gives $p<.44$ in this branch. All calculations
use integer interval endpoints in units of $2^{-36}$ with
outward rounding, including floor and ceiling for division and
multiplication, a checked positive denominator, and integer
square root with one extra unit on top. Initial $p$ bounds round
down, harmless since the upper slack exceeds one grid unit.
Intersect low squared lengths with $[1/16384,1]$ and the lower
bound from the squared minimum, computed using
$$
              m=\frac{p}{\sqrt{D^2-z^2/4}+\sqrt{1-z^2/4}} .
$$
Empty intersections and wholly negative radicands reject.

Use the seven low squared ranks to screen the intervals including
the one for $m^2$. Sort them by increasing upper endpoint.
Start with count $k=1$ and $L$ the first upper endpoint.
For each new $[l,h]$, increment $k$ and multiply $L$ by four
until $L\ge l$, then replace $L$ by $\min(L,h)$. To justify:
if $q$ is the largest actual rank yet processed (shortest has
rank one), then $q\ge k$ and its squared value is at most
$4^{q-k}L$. On inserting an interval, any increase in $q$ can
cost at most a factor of four per rank by §1. Thus the loop
cannot require $k>q$ in actual data, and clipping is valid since
$h$ bounds every processed value. Reject if $k>7$ or
$4^{8-k}L<1$, since rank eight is one.

If not yet excluded, bisect each free axis at the grid midpoint
rounded down, keeping both closed parts. A live box at depth 19
would stop the checker with an error. The exact [replay](replay.txt)
lists the diameter, mark and selected seam words, optional extra
seed, type, number of known active pairs, box calls and maximum
depth. There are 113 base charts, 11 calibrated without extra
seed, 31 calibrated with extra seed, and one reflection chart.
**72,140** box calls reach maximum depth **12**, with **zero**
open boxes. These are necessary masks, not a count of geometric
placements. The coverage above therefore excludes every
hypothetical counterexample in the stated case. $\square$
