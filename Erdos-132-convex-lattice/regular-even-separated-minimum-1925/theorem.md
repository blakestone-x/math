# The separated minimum for a regular even diameter layer

Let $S$ be a finite planar set of $n$ distinct sites, with second-largest
distinct distance one and diameter $D=2R>1$. Suppose its diameter
endpoints are exactly the vertices $A$ of a regular even $k$-gon, $k\ge4$,
centered at the origin. Set
$$
  \theta=\pi/k,\quad C=\cos\theta,\quad
  a=RC,\quad r=\sqrt{1-R^2\sin^2\theta}-a.
$$
Assume $r>1/2$ and that the unit distance occurs on more than $n$
unordered pairs. Write $m$ for the shortest positive distance.

**Theorem.** If $m<D-1$, then $m$ occurs on at most $n$ pairs. More
precisely, writing $B$ for the non-diameter sites with a unit partner
and $I$ for all remaining sites, $b=|B|$, $i=|I|$, one has
$$
 i\le k/2-1,\qquad
 M:=\#\{\text{pairs at }m\}
 \le
 \begin{cases}
   b+3i & (k\ge6),\\
   b+5i & (k=4).
 \end{cases}
$$
In particular $m$ and $D$ are two different rare distances in this
case. Arbitrary positions in the interior of the intersection of the
active unit disks are allowed. There is no assertion for $m\ge D-1$.

## 1. A contact count

Every site outside $A$ lies in the intersection $K$ of the closed
unit disks centered at $A$. The maximum radius in $K$ is $r$, attained
precisely on the $k$ rays midway between consecutive vertices of $A$.
Indeed the most distant active vertices are those nearest in angle to
the opposite ray, and the worst angular offset is $\theta$. The maximal
radius solves $r^2+2rRC+R^2=1$. These $k$ points are called junctions;
only junctions can have more than one unit contact to $A$, and they
have exactly two. Also $a<1/2$ by $r>1/2$, so no two vertices of $A$
are at unit distance (the longest subdiameter chord is $2a$).
Opposite junctions cannot both be present since $2r>1$.

Call a unit pair with both ends outside $A$ a cut. A cut endpoint
is a strict hull vertex of $S$: the disk centered at the other
endpoint contains $S$ and exposes it by the tangent line. The
diameter endpoints are also strict hull vertices, using diameter
disks. Each chosen junction is strictly exposed in its radial
direction, since every nonactive site has radius at most $r$ and
the largest active projection in this direction is $a<r$.
Thus these sites are ordered cyclically by angle, with each
cut endpoint or junction in a gap between successive active vertices.

Every cut crosses every disjoint diameter or unit edge. In fact put
its ends at $(\pm1/2,0)$. All other sites have horizontal coordinates
strictly between $-1/2$ and $1/2$ and belong to both unit disks.
Any two of these sites $U,V$ in the same closed half-plane with
$y_U\ge y_V\ge0$ satisfy
$$
       |UV|^2<(|x_U|+1/2)^2+y_U^2\le1.
$$
Reflection gives the other half, proving the crossing assertion.

A cut therefore separates the active vertices into two consecutive
blocks of size $k/2$, one end of each diameter on each side. In
particular it joins opposite gaps. Let $q\le k/2$ be the number of
pairs of opposite gaps having cuts. In one such gap pair with $s_1,s_2$
cut endpoints respectively, there are at most $s_1+s_2-1$ cuts:
in the two forward cyclic lists their index pairs are coordinatewise
ordered since disjoint cuts cross. The unit contacts of these endpoints
to $A$ number at most four in total. Indeed each endpoint can meet
only the two active vertices bounding the opposite gap by angular
order. On either side only the first cut endpoint can meet the first
opposite bounding vertex, or the edge would not cross a cut at an
earlier endpoint. Likewise only the last can meet the last.

A junction in either gap must itself meet a cut: otherwise its two
unit edges to the opposite bounding vertices would both have to cross
one fixed cut there, impossible since the two vertices are on
opposite sides of its line. Thus at most $k/2-q$ junctions have
no cut. Summing the preceding bounds, the unit count $N$ satisfies
$$
 n<N\le b+3q+(k/2-q)\le b+3k/2.
$$
This proves $i\le k/2-1$. It also ensures $b\ge3$ (each cut-bearing
gap pair uses two sites and $q>k/4$).

## 2. Local directions and the component estimate

Put $t=\max(R,r)$. We will verify below that $t<0.583$.
Every pair from $A$ to its complement has length at least $D-1$
by comparison to a diameter mate. The shortest active chord
$2R\sin\theta$ also exceeds $D-1$: from $r>1/2$ we have
$$
 R< w:=\frac{\sqrt{C^2+3}-C}{2},\qquad
 2w-1=\frac{1-C}{w+1/2+C}<1-C\le\sin\theta .
$$
Consequently no shortest edge meets $A$.

For each site $X\in B$ fix one unit partner $P$ in $S$ and assign
the outward unit normal $v_X=X-P$. For all $Y\in B\cup I$ other
than $X$,
$$
                 2v_X\cdot(Y-X)\le-|Y-X|^2<0.             \tag{1}
$$
Thus the sites of $B$ are strict vertices of their own convex hull
and of the hull of $B\cup I$. Every shortest edge with both ends in
$B$ joins consecutive vertices of the hull of $B\cup I$ (hence also
of the polygon on $B$). To see this,
the endpoint normals differ in norm by at most $D+m<1.332<\sqrt3$,
so their shorter angular separation is below $120^\circ$. On the
corresponding positive turn along the polygon any intervening vertex
would have exterior turn at least $120^\circ$ in total along that path:
indeed a triangle formed by the two ends and that vertex has angle
at most $60^\circ$ there since the opposite side is shortest. The
two subpath chords have a turn of at least $120^\circ$, impossible
since all the path edge directions lie between the two endpoint
tangents in the turn direction, an interval of width below
$120^\circ$. Here one can traverse in either cyclic sense to select
the shorter normal interval; the assigned outward normals strictly
expose their vertices, so the boundary tangents in between occur in
that interval by convexity. This proves the side assertion.

Now take a connected component of the shortest-edge graph on $I$,
including a possible isolated vertex. Its shortest neighbors in
$B$ are at mutual distances at most $(i+1)m$, by paths through the
component. We show in §3 that their assigned normal directions
fit in a common arc of width

* less than $60^\circ$ for $k\ge6$;
* less than $120^\circ$ for $k=4$.

For $k\ge6$ orient the shortest edges inside this component and
from it to its $B$ neighbors by increasing projection in a generic
direction slightly counterclockwise beyond the upper end of that
arc, still less than $60^\circ$ counterclockwise from every one of
these normals. If there are no such neighbors use any generic
direction. Each $I$ site has outdegree at most three, since shortest
edges at one point are separated by at least $60^\circ$ and outgoing
directions lie in an open semicircle.

At $X\in B$ any outgoing edge in this orientation must lie strictly
between its positive tangent (rotate $v_X$ counterclockwise by
$90^\circ$) and $60^\circ$ counterclockwise from that tangent, by
(1) and the positive projection condition. This is a **fixed** open
sector at $X$ independent of the component, so at most one such
edge leaves $X$ across all components. If one does, the next side
from $X$ in the counterclockwise polygon on $B$ cannot be shortest:
if shortest, it is a side of the hull of $B\cup I$ too, with the same
forward orientation since $b\ge3$. Its direction would be between
the positive tangent and the outgoing edge, because it points
inward from the tangent and all sites are on its left. This violates
the angular separation of shortest edges.

It follows that each outgoing edge from $B$ consumes a different
missing forward shortest side of the polygon on $B$. Counting
these edges and the actual shortest sides together costs at most
$b$, proving $M\le b+3i$.

If $k=4$, we have $i\le1$. For the sole possible site of $I$,
the directions from it to its shortest neighbors in $B$ make acute
angles (allowing zero) with the respective normals by (1). Thus they
lie in an arc narrower than $300^\circ$, giving at most five such
neighbors. The bound $M\le b+5i$ follows, which is at most $n$ since
$i\le1$.

## 3. The normal arc estimates

The function $w$ above is the limiting value of $R$ for $r=1/2$,
and also of $r$ for $R=1/2$ by symmetry. Thus $t<w$, since $R,r>1/2$.
As $w$ decreases with $C$, substitution at $k=4,6,8$ gives,
respectively,
$$
 w<0.583,\qquad w<0.5355,\qquad w<0.520.
$$
These follow by inserting the indicated upper bounds $z$ into
$z^2+Cz>3/4$, using respectively $C>0.707,0.866,0.923$.

Each $X\in B$ has $1-t\le|X|\le r$. The angle between its radial
direction and $v_X$ is at most $\alpha$, where
$$
 \cos\alpha=\frac{1+r^2-t^2}{2r}\ge \frac{1}{2t}.
$$
Indeed the cosine rule gives the lower bound
$(1+|X|^2-t^2)/(2|X|)$, decreasing for $|X|\le t<1/\sqrt2$.
Two neighboring $B$ sites of the same component (meaning adjacent
to that component, not necessarily to each other) differ radially
in angle by at most $2\beta$, where
$$
        \sin\beta=\frac{k(D-1)}{4(1-t)},\qquad
        0\le\beta<\pi/2.
$$
This follows from the mutual distance bound and the lower radius
$1-t$, and the estimates below ensure the fraction is below one.
Their normals are therefore at angular distance at most
$2(\alpha+\beta)$. The following bounds use terminating decimals
as exact rationals.

* For $k\ge8$, $\sin\alpha<0.275$ from $t<0.520$. Also
  $k(D-1)<\pi^2/(2k(1+C))<0.33$ using $1-C\le\theta^2/2$
  and $\pi^2<10$, so $\sin\beta<0.172$.
* For $k=6$ and $R\ge r$, the lens equation gives
  $\cos\alpha=r+RC$, hence $\sin\alpha=R\sin\theta<0.268$.
  Also $\sin\beta<6(0.071)/(4(1-0.5355))<0.230$.
* For $k=6$ and $R<r$, we have $\sin\alpha<0.36$ from $t<0.5355$.
  Moreover $2R<1/\cos(\theta/2)<1.036$ by the lens equation.
  Thus $\sin\beta<6(0.036)/(4(1-0.5355))<0.117$.

In all three cases $\alpha,\beta<30^\circ$ and
$\sin(\alpha+\beta)\le\sin\alpha+\sin\beta<1/2$, so
$\alpha+\beta<30^\circ$. Finally for $k=4$ we have
$\cos\alpha>0.85,\ \sin\alpha<0.52,\ \sin\beta<0.4$,
whence $\cos(\alpha+\beta)>0.85(0.91)-0.52(0.4)>1/2$.

Thus the normal directions are pairwise within the asserted bounds.
Since the bounds are strictly below $120^\circ$, they hold on one
common arc: unwrap around one normal. If the interval between the two
extremes in this lift exceeded the bound, it would be narrower than
$240^\circ$, so its complementary angular difference would also exceed
the bound, impossible.
