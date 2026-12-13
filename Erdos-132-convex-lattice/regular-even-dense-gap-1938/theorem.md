# Rare distances for a regular even diameter layer with a densely occupied gap

Let a finite set of $n$ distinct planar sites have as its **exact set
of diameter endpoints** the vertices $A$ of a regular even $k$-gon.
Normalize the second-largest distance to one. Write
\[
 k=2h,\quad \theta=\pi/k,\qquad D=2R>1,\qquad
 r=\sqrt{1-R^2\sin^2\theta}-R\cos\theta ,
\]
where $R$ is the polygon's circumradius and $D$ the diameter. Take the
origin at its center. Suppose $r>1/2$. Write $B$ for the sites outside
$A$ incident to a unit pair. Partition the directions into the $k$
half-open gaps from one active vertex to the next counterclockwise,
including the starting ray. Let $q$ be the maximum number of sites
of $B$ in one such gap.

**Theorem.** If either
\[
       k\ge12\,000,\ q\ge12\,000,\qquad\text{or}\qquad
       k\ge100\,000,\ q\ge2\,000,
\]
then at least two different distances occur on at most $n$ unordered
pairs each. No restrictions are imposed on the remaining sites.

The proof uses many monotone cross-distance tables on actual sites.
In a table of sufficiently small surplus, the [antidiagonal rigidity
theorem, §5](../four-by-seven-antidiagonal-rigidity-1933/theorem.md)
puts **all** points of each list on one circle, with the same center
for the two lists. In particular this applies to the extra corner
in a list even if that corner is not part of a long progression.

## 1. Contact accounting

Suppose for a contradiction that every distance except $D$ occurs
more than $n$ times. The diameter occurs $k/2$ times. If $L$ counts
all distinct distances, then
\[
     (L-1)(n+1)+k/2\le\binom n2,\qquad  L<n/2.                  \tag{1}
\]
Write $b=|B|$, $i=n-k-b$. All sites outside $A$ lie in the intersection
$K$ of the closed unit disks centered at $A$. The largest radius in
$K$ is $r$, attained exactly at the gap midpoints in angle, called
junctions. These are the points of $K$ with two active unit contacts;
all other boundary sites have one. Indeed the farthest active vertices
are those nearest in angle to the opposite ray. In particular,
$r^2+2Rr\cos\theta+R^2=1$ and $r>1/2$ imply
$2R\cos\theta<1$, so no pair in $A$ has unit length.

A **cut** is a unit pair outside $A$; let $C$ be the set of all its
endpoints. We use the contact accounting of
[the separated-minimum proof, §1](../regular-even-separated-minimum-1925/theorem.md)
only; its minimum-distance hypothesis is not needed. Here are the
details. A cut endpoint is strictly exposed on the hull of the full
set by the unit disk centered at its partner. So are the active
vertices by diameter disks, and every occupied junction by its
radial support, since $R\cos\theta<1/2<r$. Thus these points are
ordered on the hull by polar angle. In particular a cut endpoint
is strictly outside the active polygon, hence in an open gap.

Every cut crosses every disjoint pair of length at least one.
Place its ends at $(\pm1/2,0)$. The remaining points have
$|x|<1/2$ and lie in both unit disks. For points $U,V$ on the same
closed side with $y_U\ge y_V\ge0$,
$|UV|^2<(|x_U|+1/2)^2+y_U^2\le1$; reflect for the other side.
Thus cuts join opposite gaps, separating the two ends of each
diameter. In a pair of opposite gaps with $s,t$ cut endpoints
on the two sides and at least one cut, there are at most $s+t-1$
cuts: their index pairs in the two forward cyclic lists are
coordinatewise ordered by crossing. There are at most four active
unit contacts of these endpoints, two per side. Only the two active
vertices bounding the opposite gap are eligible. Only the first
cut endpoint on a side can reach the first such vertex, since
otherwise that edge would miss a cut at an earlier endpoint;
similarly for the last. A junction in a cut-bearing gap pair must
itself be a cut endpoint, since otherwise both its active unit
edges would have to cross a cut in that pair, although the two
active vertices lie on opposite sides of its line.

Let $g$ count the pairs of opposite gaps with at least three such
active contacts of cut endpoints. In a gap pair without cuts at most
one junction occurs, since opposite junctions are $2r>1$ apart.
Thus after counting one unit pair per member of $B$ as a baseline,
each of the $g$ pairs allows at most three extra pairs and every
other gap pair at most one. Consequently
\[
             n<N\le b+h+2g,\qquad
             i<2g-h\le h,\qquad g>k/4,                          \tag{2}
\]
where $N$ is the number of unit pairs.

In each of those $g$ gap pairs some cut endpoint must have radius
different from $R$. Indeed if all had radius $R$, three contacts
would include either both first-corner or both last-corner contacts,
one on each side. The two contacting sites must then be antipodes:
their angular offsets from the corresponding antipodal active rays
agree, since at radius $R$ distance to the opposite active corner
is $2R\cos(u/2)$ at offset $u\in(0,2\theta)$. Their distance would
be $D$, contrary to the exact diameter-endpoint hypothesis.

## 2. Geometry of the gap tables

Rotate to make the active rays $2j\theta$. Put $t=\max(R,r)$.
As $R,r>1/2$ and $R^2+r^2+2Rr\cos\theta=1$,
\[
 t<w=\frac{\sqrt{\cos^2\theta+3}-\cos\theta}{2},
 \qquad 2w-1=\frac{1-\cos\theta}{w+1/2+\cos\theta},
 \qquad t<1/2+0.13\theta^2 .
\]
We use only $\theta<0.01$ in these small-angle estimates. Each point
of $A,B$ or $\partial K$ has radius in $[1-t,t]$, using a unit partner
for $B$ and an active unit contact on $\partial K$. At a $B$ site $X$
the outward unit vector $v=X-W$ from a unit partner $W$ strictly
exposes $X$ among $B$, since the unit disk about $W$ contains $B$.
Its angle to $X$ is below $0.8\theta$: the cosine is at least
\[
       \frac{1+|X|^2-t^2}{2|X|}\ \ge\ \frac1{2t}\
                          >\cos(0.8\theta).
\]
Here the middle function decreases up to $t<1/\sqrt2$, and the last
inequality uses $1/(2t)>1-0.26\theta^2$ and the cosine Taylor bound.
In particular no two $B$ sites have the same ray.

In any gap we may use one of the following lists, ordered by angle:

1. all its $B$ sites;
2. its cut endpoints, with one adjacent active vertex added;
3. the arc of $\partial K$ across the closed gap, for comparison only.

The lists have the same support property internally. For list 2 the
cut disks contain all sites and the added vertex has its radial
diameter support. For list 3 use the active unit disks. In particular
the finite lists have no collinear triple. For two points in the
same list with radii $\rho\le \sigma$ and angular separation $\delta$
the tangent at the smaller radius gives
\[
   \sigma\cos(\alpha+\delta)\le\rho\cos\alpha,\qquad
          0\le\alpha\le0.8\theta
\]
where $\alpha$ is the absolute angle of its normal to its ray.
Thus
\[
        |\log\sigma-\log\rho|
               \le\delta\tan(2.8\theta)<3\theta\delta
                         \quad(\delta>0).                     \tag{3}
\]

Compare two gaps separated by $j$ steps, $5\le j\le h-5$,
in either direction. Their angular separations $\Delta$ lie in
$[8\theta,\pi-8\theta]$. Distances strictly increase on either list
as we go away in angle from a fixed point on the other. To see
this, interpolate the logarithm of the moving radius linearly
between any two sample points. By (3) its derivative with respect
to $\Delta$ is of absolute value at most $3\theta$. With moving
radius $\rho$ and fixed radius $\sigma$, the derivative of the
squared distance divided by $2\rho\sigma$ is at least
\[
      \sin\Delta-3\theta(t/(1-t)+1)>0
\]
since $\sin(8\theta)>7.9\theta$ and $t/(1-t)+1<2.1$.
This comparison also works against a fixed adjacent active
corner in the other closed gap.

## 3. Open bins

Set $T_\ell=2(1-R)\sin(\ell\theta)$. For the above gaps, use on
each side the original $B$ list, the list of cut endpoints augmented
by the **nearer** active corner (the end of the gap toward the
other gap), or just that nearer corner. All cross-distances lie
strictly in
\[
                            (T_{j-1},T_{j+1}).                 \tag{4}
\]

For the lower bound project along the direction of the chord between
unit vectors on the two nearer rays. Each site at angular offset
$u\in[0,2\theta]$ from its nearer ray contributes
$\rho\sin((j-1)\theta+u)$ to the projected separation. For a boundary
site of $K$, $\rho\ge1-R$ since $K$ contains that centered disk;
hence this contribution is at least $(1-R)\sin((j-1)\theta)$,
strictly if $u>0$. A cut endpoint is outside the polygon and has
$\rho\ge R\cos\theta/\cos(\theta-u)$. Its contribution is strictly
above the same bound because
$\sin((j-1)\theta+u)/\cos(\theta-u)$ is increasing, with derivative
$\cos(j\theta)/\cos^2(\theta-u)$, and $R>1-R$. A nearer active
corner gives strictness too. Equality on both sides would require
two boundary sites on both nearer rays, impossible by the half-open
convention (one nearer ray is an excluded upper endpoint).

For the upper bound, distance strictly increases with either radius
in $[1-t,t]$ at fixed directions, since
$1-t>t\cos(8\theta)$. If both points belong to $B$, lift each
radially to $\partial K$. By §2 the maximum for the closed boundary
arcs occurs at their two farther rays, both of radius $1-R$. Again
these are not both in the half-open lists, so the upper bound is
strict. If at least one point is an added nearer corner, angular
separation is at most $2j\theta$, so distance is at most
$2t\sin(j\theta)<T_{j+1}$. Indeed
$\sin((j+1)\theta)-\sin(j\theta)\ge\theta\sin(4\theta)>3.9\theta^2$
whereas $t-(1-R)<0.26\theta^2$.

## 4. The rank budget

Index gaps modulo $k$. Write $q_x$ for the number of members of
$B$ in gap $x$, $\delta_x=q-q_x$, and $H=kq-b=\sum_x\delta_x$.
Fix a nonempty reference gap $x$. Each gap $y=x\pm j$ for
$5\le j\le h-5$ is eligible. Let $V_{xy}$ be the number of
distinct distances of the full set in (4). Define
\[
      s_{xy}=V_{xy}-q_x-q_y+1,\qquad F=4k+36q.
\]
Then $s_{xy}\ge0$. This follows from a monotone path through the
$q_x$ by $q_y$ table of original lists; when $q_y=0$ use just
its nearer active corner instead. The open bins in each direction
have multiplicity at most two. There are $k-18$ eligible gaps,
so (1) gives
\[
 \begin{aligned}
   \sum_{y\ {\rm eligible}}s_{xy}
     &\le 4L-(k-18)(q_x-1)-b+18q\\
     &< F-H+k\delta_x,
 \end{aligned}                                                \tag{5}
\]
since replacing $4L$ by $2(k+b+i)$ on the first line leaves
$k-2i+18+18\delta_x>0$ of slack to the second. Here the two
contributions of $18q$ come from the
skipped reference comparisons and the omitted partner occupancies,
respectively. In particular $H<F$ by maximizing $q_x$. For any
reference the sum of $\delta_y+s_{xy}$ over eligible partners is
less than $F+k\delta_x$.

Use as partners just the eligible gaps with
$\delta_y+s_{xy}\le q/28$. Call this set $P_x$. Then
\[
      k-|P_x|\le18+28(F+k\delta_x)/q,\qquad
      F/(kq)\le1/300.                                        \tag{6}
\]
The latter bound holds in both size ranges of the theorem.

## 5. Fixing the center and both radii

First choose $x$ with $q_x=q$. For every $y\in P_x$ the original
table has both dimensions at least $27q/28$ and surplus at most
$q/28$. Thus the small-surplus theorem applies. In fact even
dimensions at least $27q/28-3$ and surplus at most $q/28+6$
suffice for its last conclusion, since
\[
                   27q/28-3>22(q/28+6)+6
                   \qquad(q\ge2000).
\]
The circles of all these lists have one common center $Z$: they
share the entire reference list, which contains three noncollinear
points determining its circle. Except for at most two gaps in
$P_x$, each contains at most four members of $B$ not in $C$.
Indeed such points lie on the two unit support circles centered
at the vertices adjacent to the opposite gap. Each intersects the
list circle in at most two points unless the centers coincide.
An active vertex $Z$ is eligible as support for at most two gaps.

Let $G$ be $P_x$ with these possible two exceptions removed.
By (6),
\[
               k-|G|\le20+28F/q\le0.095k.
\]
Choose two distinct, nonopposite gaps $u,v\in G$ with
$\delta_u,\delta_v\le5F/(4k)$. This is possible since $H<F$
leaves more than $k/5$ gaps meeting the deficit bound before
intersection with $G$. Also each chosen deficit is below $q/28$.

For either reference $w=u,v$, (6) gives
\[
             k-|P_w|\le18+63F/q .
\]
Start over for this reference with the original lists of $w$ and
$y\in P_w$. Since both deficits and the surplus are at most $q/28$,
the same rigidity theorem applies. The original list of $w\in G$
already lies on a circle with center $Z$ and contains at least
three points, so all the original lists of these $y$ lie on circles
with this **same** center $Z$, whether or not $y\in G$. Again at
most two gaps have $Z$ as an eligible active support. Remove those
from $P_w$ to obtain $P'_w$, so each member has at most four sites
of $B$ not in $C$ and
\[
                    k-|P'_w|\le20+63F/q<0.212k .
\]
For each $y\in P'_w$, use **both** lists of cut endpoints,
each augmented by its nearer active corner. Each loses at most
three sites in net size from the original list. Sections 2–3 give
strict row and column monotonicity in suitable orders and the same
bin, hence both dimensions are at least $27q/28-3$ and the surplus
is at most $s_{wy}+6\le q/28+6$. The small-surplus theorem therefore
applies to every site of the augmented lists. Each contains at least
three original cut endpoints, so its circle is the very same one
found for that original list, centered at $Z$.

In particular for each chosen reference $w$, the set $P'_w$ has
more than $0.788k$ gaps, and thus contains partners in **each**
direction from that reference. For a fixed reference, the two different added corners
therefore lie on the same circle through its cut endpoints. Hence
$Z$ lies on the perpendicular bisector of that active chord.
The two nonopposite reference gaps give different bisectors
through zero. It follows that $Z=0$.

For every $y\in P'_u$, its added corner now forces its whole
list circle to have radius $R$, so all cut endpoints there have
radius $R$. Fewer than $0.212k<k/4$ gaps have been omitted.
This is impossible by (2), because each of more than $k/4$ disjoint
gap pairs needs at least one exceptional cut endpoint. This proves
the theorem.

This result is conditional on the specified regular diameter layer,
the strict lens-radius regime, and the displayed size assumptions.
It does not by itself handle bounded gap occupancy or general planar
sets.
