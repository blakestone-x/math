# A finite event formula for optimizing the second distance at fixed diameter endpoints

Let $A$ be a fixed set of $a\ge2$ distinct sites in the Euclidean
plane, of diameter $D$, all incident to diameter pairs. We add
$f\ge0$ distinct sites, retaining *exactly* the diameter endpoints
$A$ and diameter $D$. Among such configurations with at least two
distinct distances, maximize the number of unordered pairs at the
second largest distinct distance. Its **value is free**.

This problem reduces to at most $a-E_D$ threshold events plus
elementary boundary cases, where $E_D$ counts the original diameter
pairs. Each event is found from at most four specified sites.
Coincident events matter: a rational example below has a unique
optimal second length which is neither an original length nor the
last threshold.

We use [the prescribed-length theorem](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
(2255), including its corner and cap facts. This note concerns
optimization over the added sites and the second length, not over $A$,
and makes no lower-rank or rarity assertion.

## 1. Data and rule

Let $L$ be the largest original distance less than $D$, or zero
if none; $R$ the smallest enclosing disk radius of $A$; and
$K_s=\bigcap_{P\in A}\overline B(P,s)$. Then $R<D$ (the centroid
has all distances strictly below $D$), $K_R$ is a singleton by strict
convexity, and $K_s$ has interior for $s>R$. Write
$$
 \mathcal I=\{s:L\le s<D,\ s>R\}.
$$
Let $e(s)$ count original pairs at $s$. On this interval $e(s)=0$
except possibly at $s=L$.

Use the cyclic order of $A$ on its convex hull. A gap is an oriented
polygon side. With two sites use the two sides of the segment,
with opposite inward normals. An unordered pair of distinct gaps is
a **split** if cutting the cyclic order in them gives two blocks
and every diameter pair joins the blocks. We will show there are
$$
                       g=a-E_D
$$
splits, no gap repeated. For each of their sides $j$ with midpoint
$P_j$, length $b_j$ and inward unit normal $n_j$, form
$$
                    C_j(s)=P_j+n_j\sqrt{s^2-b_j^2/4}.
$$
For every split $\{j,k\}$ put
$$
             F_{jk}(s)=|C_j(s)-C_k(s)|-s.                       \tag{1}
$$
The radicands are positive since $s>R\ge D/2$.

**Event law.** On $\mathcal I$ each $F_{jk}$ is either strictly
positive throughout, or has a unique zero, being negative before
and positive after it. All functions are positive sufficiently near
$D$ from below. If $L\le R$, each has a zero. Count a zero at $L$
when $L>R$.

Let $T$ be the number of sites left after discarding the strict inner
mates of every diameter fan (2255 §2). For a fan at a vertex, order
its diameter neighbors in their short angular interval; the vertices
strictly between its first and last are the strict inner mates.
Use the original fans, with no iteration. For $s\in\mathcal I$ write
$q(s)$ for the number of splits with $F_{jk}(s)\ge0$ and $c(s)$ for
the number with equality.

**Optimization theorem.** For $f=0$, a second length exists precisely
if $L>0$, with answer $e(L)$. For every $f\ge1$ take the maximum
of the following list:

* If $f=1$ and $L\le R$, include $e(R)$ plus the number of sites
  of $A$ at distance $R$ from the sole point of $K_R$.
* At $s=L$ if $L>R$, and at each distinct zero in (1), include
  $$
       e(s)+f+\min\{T+q(s),\ f+\min(\lfloor f/2\rfloor,c(s))\}.
                                                                  \tag{2}
  $$
* Include $f+\min(T+g,f)$, attained on a whole left neighborhood
  of $D$ excluding $D$.

This finite list suffices; every entry is attained with a genuine
second length. One may obtain $q,c$ by starting with all
always-positive splits, then activating the split groups in order,
counting the current group both as active and as equal.
For exact algebraic input, equality of event times can be tested
using the unsquared distance equation with nonnegative radicals,
or an equivalent real polynomial system with positive-root auxiliary
variables. Numerical rounding of roots is not part of the rule.

## 2. Counting splits

For $a=2$ there is one split as asserted. Otherwise the sites are
strictly exposed and disjoint diameter edges cross (2255 §2).
At a vertex $U$, all its mates fit in an angular interval of width
at most $\pi/3$. They form a consecutive list in the vertex order
viewed from $U$. Indeed a site strictly between two successive mates
$P,Q$ cannot itself be at diameter distance from $P$ or $Q$:
it is at radius strictly less than $D$ from $U$, within that wedge.
For example it lies strictly between $U$ and the corresponding
point of the radius-$D$ arc, both in the $D$-disk at $P$.
It cannot have a disjoint spoke crossing both $UP$ and $UQ$, either,
as the required arcs for its other endpoint are disjoint.

Start just after a gap and index the sites $1,\ldots,a$.
A diameter $i<j$ requires the second gap to be after some
$t\in[i,j-1]$. Intervals belonging to disjoint diameter edges
intersect by crossing. For incident edges the only disjoint case
is $ij,jk$ with $i<j<k$. Thus a second gap exists unless some vertex
$j$ has mates on both sides of it in the linear order: pairwise
intersecting integer intervals have common intersection. At most one
such blocking vertex is possible, as otherwise an incoming edge of
the earlier one and an outgoing edge of the later one would be
disjoint and noncrossing. By consecutiveness a vertex of degree
$b$ blocks exactly the $b-1$ starting gaps between successive mates.
There are therefore $a-(2E_D-a)=2g$ unblocked gaps. Each has only
one partner, since a site between two possible partner gaps would
require mates simultaneously in disjoint blocks. Pairing gives $g$.

## 3. Every split activates

Fix a split. Write the two successive blocks as
$$
                         A_1,\ldots,A_u;\quad B_1,\ldots,B_v
$$
and denote their first and last sites by $P,Q$ and $U,V$,
respectively. The split sides are $j=VP$ and $k=QU$.
We have $PU=QV=D$ (length notation). For example if $P$ and $U$
are not mates their respective diameter edges to later sites
in the other blocks are disjoint and noncrossing. Reverse the
order for $Q,V$.

First we construct points of $K_D$ more than $D$ apart, one
strictly beyond each of $VP,QU$. Assume $a\ge3$. In a rigid
coordinate frame allowing reflection put $P=(0,0),U=(D,0)$, the
remaining $B$ sites above this line and the remaining $A$ sites
below. This is possible by convex polygon order; either of the
remaining lists may be empty. For small $\theta>0$ put
$$
 X=P+D(1-\cos\theta,\sin\theta),\qquad
 Y=U-D(1-\cos\theta,\sin\theta).
$$
Then $XU=YP=D$. All other mates of $P$ lie strictly above $PU$,
so their distances from $X$ decrease strictly at first; all
nonmate inequalities are strict by continuity. The reflected
argument applies to $Y$. Thus $X,Y\in K_D$, and
$XY^2=D^2(5-4\cos\theta)>D^2$.

For $V\ne U$ its first coordinate is positive by $UV\le D$;
consequently the upward tangent at $P$ goes strictly beyond $VP$
on the side opposite $U$. Similarly for $Q\ne P$ the first
coordinate of $Q$ is less than $D$ by $PQ\le D$, so the downward
tangent at $U$ goes strictly beyond $QU$ on the side opposite $P$.
For $V=U$ the side $VP$ is $UP$ itself, and the other block sites
are below the line, as required. Likewise for $Q=P$ they are above.
If both blocks are singletons use the same $X,Y$ with opposite
half-planes directly. In every case strict outward placement holds
for sufficiently small positive $\theta$.

Move $X,Y$ slightly toward the centroid. The points are now in the
interior of $K_D$, retaining the two exterior half-planes and
distance greater than $D$. Thus for all $s<D$ sufficiently close
to $D$ they are in $K_s$.

We detail the correspondence with 2255 §3. For $s\in\mathcal I$,
any two points of $K_s$ at distance at least $s$ lie beyond
a pair of split sides. Maximizing within these caps gives a
pair of corners at least as far apart. Each such corner is
supported by the ends of the opposite side and lies strictly
inward of that side line, so the maximizing pair is precisely
$C_j(s),C_k(s)$ (in the exterior caps of $k,j$, respectively).
The same description applies to the oriented segment.
This proves $F_{jk}(s)>0$ near $D$.

For every split side $j$, the displayed $C_j(s)$ actually belongs
to $K_s$ throughout $\mathcal I$. The condition is relatively
closed by continuity. Wherever it holds, the two defining sites
are the only tight centers by 2255 §2 (all active subdiameters
are $\le s$), so the other constraints remain strict locally.
This makes the condition relatively open, and it holds near $D$
by the previous paragraph. Thus it holds everywhere on the interval.
In particular whenever (1) is nonnegative it describes a corner
pair in $K_s$; by the support rule its caps can only be those of
that split. Conversely every pair of corners of $K_s$ at least
$s$ apart is obtained in this way, with no ambiguity in its
split.

Suppose now $F_{jk}(s)\ge0$ and $s'=s+\Delta<D$ with $\Delta>0$.
Extend the segment between these two corners by $\Delta$ at both
ends. Both extended endpoints belong to $K_{s'}$ by the triangle
inequality. They are still in their original labeled caps:
each original endpoint has positive exterior signed distance
from its own side line while the other endpoint has strictly
negative signed distance there (a point on the side line
cannot reach $s$ from any point of $K_s$, by 2255 §3).
Extending only increases the positive signed distance.
Maximizing in these same two caps at $s'$ proves
$$
                         F_{jk}(s')\ge F_{jk}(s)+\Delta .
$$
Continuity now gives the event law when $L>R$. If $L\le R$,
both corners tend to the unique point in $K_R$ as $s\downarrow R$,
so the limiting value is $-R<0$ and a zero is necessary.

## 4. Optimality

Every possible second length is at least $L$ and, if $f>0$,
at least $R$. The endpoint $R$ is covered by the singleton rule;
for $s\in\mathcal I$ the corner matching of 2255 has exactly
$c(s)$ equality edges and $q(s)-c(s)$ strict edges by §3.
Hence 2255 gives (2) with simultaneous attainment for each
$f\ge1$, whether or not the optimizing construction needs all
the qualifying corners. In particular no new diameter endpoint
is introduced. At any $s>L$ which is not an event, we have
$e(s)=c(s)=0$ and $q(s)\le g$. Thus the last entry dominates
every such value, and equality holds sufficiently near $D$
by the event law. This proves the rule.

## 5. Examples and possible coincidences

* For a segment, $R=D/2$, $L=0$, and the unique event is
  $D/\sqrt3$ from the two opposed circle intersections.
  For an equilateral triangle there are no splits. One extra
  site at the circumcenter gives three pairs at the second
  length; at generic larger lengths one extra gives at most two.
* For $g\ge2$ take $g$ unit-length diameters centered at the
  origin, their projective directions in cyclic order with
  successive gaps $2\theta_i$ near $\pi/g$. The diameter graph
  consists of these $g$ disjoint edges. The blocks between
  antipodally opposite polygon gaps form the $g$ splits since
  each contains exactly one end per diameter. Here
  $L=\max_i\cos\theta_i$ by the least projective gap, and
  the corner separation for split $i$ at $s\ge L$ is
  $2\sqrt{s^2-\sin^2\theta_i/4}-\cos\theta_i$;
  this is positive since $L\ge1/\sqrt2$. The event is at
  $$
                      \frac{\cos\theta_i+\sqrt{\cos^2\theta_i+3}}{3}.
  $$
  At equal spacings it lies strictly between $L$ and $1$;
  by continuity all events stay in that interval for small
  perturbations. The expression decreases strictly in $\theta_i$.
  Thus every ordered grouping of the $g$ splits by event times
  occurs: assign the corresponding small ordered perturbations,
  equal on each group, subtracting their mean to keep the sum.
* A rational example, in clockwise order, starts at $(0,1/2)$,
  then $(15/34+1/200,4/17)$, $(15/34-1/200,-4/17)$, $(0,-1/2)$,
  followed by the reflections of the third and second points
  across the vertical axis. Here $D=1$, $L=15/17+1/100$ occurs
  once, $R<L$ and $T=6$. The opposite side pairs have one double
  event in $(.93,.94)$ by vertical symmetry and one single event
  in $(.94,.95)$, certified by the rational endpoint tests in
  the accompanying verifier. For $f=4$ the maximum at the double
  event is $10$, against $9$ at $L$ or at the last event and
  $8$ at other feasible lengths. This proves the necessity of
  considering earlier collisions, not just the original and
  final regimes.

Run `python3 verify.py` for exact checks of the rational fixture,
split counts for small abstract crossing graphs, and the finite
maximization on abstract event schedules. These checks are not
assumptions of the general proof.
