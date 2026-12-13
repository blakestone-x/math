# Charging the shortest contacts without a tiling error

This proves the finite estimates used in the [second-order theorem](theorem.md).
Normalize the second-largest distinct distance to one. Write $D$ for the diameter,
$m$ for the minimum separation, $p=D^2-1$, and $\tau=p/m$.
The unordered pair counts at one and $m$ are $N,M$, respectively.
Use $A,B,U$ for the diameter endpoints, the other unit endpoints and the remaining
sites, respectively, and $a,b,u$ for their sizes. Here
$$
 n\tau\to\infty,\qquad \sqrt n+(9n/8-\min(N,M))_+=O(\sqrt n).
$$
By [1935 §§1 and 3](../near-nine-eighths-third-rank-1935/theorem.md),
$$
 \begin{gathered}
 \tau\to2,\quad m=O(n^{-2}),\qquad
 a,b,v=3n/8+O(\sqrt n),\quad u=n/4+O(\sqrt n),\\
 3u-e_U=O(\sqrt n).
 \end{gathered}                                                     \tag{1}
$$
Here $v$ counts **doubles**: members of $B$ having exactly two unit
neighbors, both in $A$. For any subset $Y$ let $e_Y$ count
length-$m$ edges inside it, and use $e_{Y,Z}$ for lengths $m$
between disjoint subsets. All such counts use the entire graph, without
deleting edges across tiles.

Let $L$ be the excess leaf count from
[1872, leaf charge](../joint-shortest-second-longest-multiplicities-1872/leaf-charge.md):
sum over diameter pivots the number beyond the first of their neighbors
having no other diameter mate. Let $q$ count the occupied pairs of
opposite gaps of the active polygon: each unit edge wholly in $B$
(a cut) joins strict hull vertices in such a pair of gaps between
consecutive sites of $A$. The cited proof shows that the $2q$ gaps
are distinct. It gives
$$
       N\le a+b-L+q+v,\qquad v+2q\le\min(a,b).                      \tag{2}
$$
Indeed it applies on $A\cup B$, with $D<\sqrt2$ and $a\ge3$
eventually. In each of the $2q$ occupied gaps mark one cut endpoint.
Let $T\subseteq B$ be these marks and all doubles, and write
$$
      \alpha=a-v-2q\ge0,\qquad r=b-v-2q=|B\setminus T|\ge0.
$$
Both are $O(\sqrt n)$. Put $V=B\cup U$.

## 1. Three shortest-edge estimates

First,
$$
                    e_A+e_{A,V}\le L+a.                           \tag{3}
$$
For any mate $P$ of $i\in A$, a shortest contact $Y\in V$
must satisfy
$$
   \frac{i-Y}m\cdot\frac{i-P}D\ \ge\ \frac{p+m^2}{2Dm}\ \longrightarrow\ 1,
$$
since $|Y-P|\le1$. Two such rays must be at angular separation at
least $\pi/3$, so there is at most one. If $|i-j|=m$ inside
$A$, the two mate sets coincide. Otherwise exchange $i,j$ so
some mate $P$ of $i$ is not mated to $j$. The same inequality
with $Y=j$ applies. For a mate $Q$ of $j$, on the other hand,
$(i-j)/m$ has negative projection on $(j-Q)/D$, by
$|i-Q|\le D$. This is impossible since the two unit normals are at
distance at most $(m+D)/D=1+o(1)$, so their dot product is bounded
away from zero on the positive side. Two shared mates would make
$i,j$ intersections of two radius-$D$ circles with centers at
most $D$ apart, separated by at least $\sqrt3D$. Thus these are
leaves of the same pivot. The leaves there lie on an arc of width at
most $\pi/3$ by the diameter bound. Shortest edges join consecutive
ones, proving (3).

Second, the shortest graph on $B$ is a forest, and for **every**
subset $W\subseteq U$,
$$
                       e_W+e_{B,W}\le3|W|.                        \tag{4}
$$
Choose at each $X\in B$ a unit partner $P$ and the normal
$w_X=X-P$. For all $Z\in V$ the unit disk at $P$ gives
$w_X\cdot(Z-X)\le-|Z-X|^2/2$.
In each connected component of the shortest graph on $B\cup W$
the normals so chosen lie in an angular interval shorter than $\pi/2$:
the diameter of the component is at most $nm=o(1)$, so pairwise
normal differences have norm $\le D+nm<\sqrt2$. Unwrap about
one normal; the spread is then below $\pi$ and the extremes
themselves form an acute pair. Orient edges toward increasing generic
projection, choosing the projection direction sufficiently near the
middle of this interval to have signed angle $\xi_X$ from each
$w_X$ with $0<|\xi_X|<\pi/4$. Without such normals use any
generic direction.

For $\xi_X>0$, a step from $X$ along an outgoing edge has
angle in $[\pi/2-\xi_X,\pi/2)$ relative to the projection
direction, by the unit disk. Reflect the interval for negative tilt.
Thus each $B$ site has outdegree at most one. An undirected cycle
in $B$ is impossible: its least projection vertex would send both
incident edges outward.

Now $Y\in W$ has at most one incoming edge from $B$ per tilt
sign, by angular separation. For one such edge $X\to Y$ of
positive tilt, put $e=(Y-X)/m$; then $w_X\cdot e\ge-\sin\xi_X$.
For any outgoing unit direction $e'$ from $Y$,
$$
        w_X\cdot e'\le -w_X\cdot e\le\sin\xi_X
$$
by applying the same disk to $Y+me'$. Thus the angle of $e'$
relative to the projection belongs to
$[\pi/2-2\xi_X,\pi/2)$, an interval of length below $\pi/2$
containing at most two shortest rays. If both signs enter, the two
permitted intervals are disjoint and no edge leaves. Without incoming
edges from $B$, at most three rays can leave in an open semicircle.
Hence outdegree plus the number of incoming $B$ edges is at most
three per $W$ vertex, proving (4). This uses the projection idea of
[1920 §4](../sharp-relative-gap-nine-eighths-1920/theorem.md)
but permits both tilt signs and no active targets.

Third, we shall prove that uniformly in $Y\subseteq B$,
$$
                     e_Y\le |Y\setminus T|+o(\sqrt n).            \tag{5}
$$
This is stronger than the forest bound when many marked sites occur.

## 2. Separating the marked sites

For every fixed $k\ge4$, all but $O_k(1)$ of the sites of $T$
have no other site of $T$ within $km$. We give details, including
cut endpoints, because errors of order $\sqrt n$ would affect the
second-order estimate.

At a double use both unit normals, and at a cut endpoint use one
normal coming from its cut. All strictly expose their sites on $V$;
a cut normal also strictly exposes on the entire set since its partner
belongs to $B$. Suppose two marked sites $X,Y$ have separation
$h\le km$. Their combined normals span an angle less than $1.2$
radians for large $n$, by the diameter comparison in §1 and
$D+km\to1$. We claim this angle is at least
$\sigma=1/(1000k)$.

If both are cut marks and the angle is smaller, consider the hull path
from one to the other traversing the small normal interval, reversing
their order if necessary. The cyclic order of the marked cut endpoints
and active sites is unchanged on enlarging $A\cup B$ to the whole
set since these sites remain strictly exposed. The marks are in
different gaps, so the path contains some $i\in A$ between them.
All edges of the path make angle at most $\sigma$ with a common
tangent direction, and any diameter normal $w_i=(i-P)/D$
lies in the same small normal interval. Projecting the path onto that
tangent gives $|i-X|\le h/\cos\sigma$. This contradicts
$$
    \frac{p}{2D}\le w_i\cdot(i-X)
       \le (w_i-w_X)\cdot(i-X)\le\sigma h/\cos\sigma ,
$$
using $|X-P|\le1$ and the cut support at $X$.

Otherwise take $X$ a double. The following extends the
[1920 §3 slope comparison](../sharp-relative-gap-nine-eighths-1920/theorem.md).
Assume a combined width below $\sigma$. Put $X=(0,0),Y=(h,0)$.
All $X$-normal first components are $\le-h/2$, and all $Y$-normal
first components $\ge h/2$, by support on $V$. Hence $h\le\sigma$
and all first components are bounded in absolute value by $\sigma$.
After reflection all chosen partners lie above the horizontal.
Call those of $X$ by $P,Q$, with $P_x>Q_x\ge h/2$; let $Z$ be
the leftmost chosen partner of $Y$. Then $Z_x\le h/2$, and
$Z_x<Q_x$. In fact a double $Y$ has two distinct abscissas and
a cut $Y$'s partner would be nonactive, so could not equal $Q$
even on the common bisector.

Both $P-Q$ and $Z-Q$ have slopes of absolute value at most
$2\sigma$. For the first use the unit circle of $X$; for the
second subtract squared heights and use
$$
  |Z_x+Q_x-h|\le Q_x-Z_x,\qquad Q_x-Z_x+h\le2\sigma.
$$
All partner heights exceed $0.99$.
For a diameter mate $i$ of $Q$ one has
$$
 (P-Q)\cdot i\ge0,\qquad (Z-Q)\cdot(i-Y)\ge0,
$$
by the diameter at $Q$, the unit ties at $X$, and
$|Z-Y|=1\ge|Q-Y|$. Consequently with $s=|i|\le1$
we have $|i_x|\le h+2\sigma s$. Also
$2Q\cdot i=s^2-p$, giving $|i_y|\le0.52s+0.51p$. Therefore
$s\le3h+2p\le9km$ eventually.

If $P$ were not a mate of $i$, then
$(P-Q)\cdot i\ge p/2$, impossible since $|P-Q|\le\sigma$.
If any chosen partner $Z'$ of $Y$ were not a mate of $i$,
then $(Z'-Q)\cdot(i-Y)\ge p/2$, also impossible since
$|Z'-Q|\le h+\sigma\le2\sigma$ and $|i-Y|\le10km$.
Here $p/m\to2$. This already excludes $Y$ a cut mark.
For two doubles, both would have their two partners among mates
of $i$. Every $C\in V$ satisfies for every such mate $P'$
$$
 \frac{i-C}{|i-C|}\cdot\frac{i-P'}D
       \ge\frac{p+|i-C|^2}{2D|i-C|}>0 ,
$$
with equality precisely for unit contacts. Two equalities must hit
the extreme normals in the mate fan at $i$, which spans at most
$\pi/3$. Hence both doubles have the same two partners, impossible
since the two circle intersections are separated by at least
$\sqrt{4-D^2}>1$. This proves the width claim.

Select a maximal $100km$-separated subfamily of the offending
sites, choosing one offending pair starting at each. The interiors
of their combined normal intervals are disjoint. Indeed for a
direction in such an interior take a maximizer on $V$ and turn
coordinates so that direction points right. If the two extreme
normals are based at $P_-,P_+$ and have angles
$-\eta,\gamma$ with $0<\eta,\gamma<1.2$, then the maximizer
$Z$ has $Z_x\ge\max((P_-)_x,(P_+)_x)$.
Support implies $(P_-)_y\le Z_y\le(P_+)_y$ and
$Z_x-(P_-)_x\le\tan\eta\,(Z_y-(P_-)_y)$.
Thus $Z$ is within $km/\cos(1.2)$ of $P_-$, hence within
$4km$ of the first member of the pair. This also works for
coincident bases. The same maximizer cannot serve two selected pairs.
Therefore at most $2\pi/\sigma$ sites were selected. The full
exceptional count is $O_k(1)$ by $m$-separation in disks of radius
$100km$ about these selected sites.

For (5) take the shortest forest induced on $Y$. In each tree
with at least two nonexceptional marks, the graph balls of radius
$\lfloor k/3\rfloor$ at those marks are disjoint. Each contains
at least $\lfloor k/3\rfloor$ other vertices by following a path to
another such mark, none of those vertices marked. Their total number
is at most $r$. Every tree with fewer such marks has at most its
number of unmarked vertices plus its exceptional marks in edges.
Summing, the excess in (5) is bounded by
$O_k(1)+r/\lfloor k/3\rfloor$. Divide by $\sqrt n$, take
$n\to\infty$ and then $k\to\infty$.

A useful local consequence is that in any fixed finite number of
disks of radii $O(m\sqrt n)$ there are only $o(\sqrt n)$ marked
sites in total. Indeed marked sites are strictly exposed on their
own layer, so each such disk contains a convex list of perimeter
$O(m\sqrt n)$, by integrating widths. Nonexceptional marks in that
list are separated by $km$; equivalently apply the perimeter bound
to their own convex hull. One- and two-site lists cause no issue.
The same order of limits proves the assertion.

## 3. Whole components and the boundary debit

Select any bounded number of connected components of the shortest
graph induced on $U$. Divide them into two classes: those declared
interior must have no shortest edge to $B$, and the others are called
boundary. For each selected component of size $s$ put
$d(s)=\sqrt{12s-3}$. Let $D_i,D_b$ be the sums of these numbers
over the respective classes. Then
$$
                  9n-5N-3M\ \ge\ 3D_i+D_b-o(\sqrt n).            \tag{6}
$$
The classification here is finite; in the limiting application we
charge only atoms known to be interior at the higher rate.

Indeed, the straight shortest graph is planar by minimum separation,
and after dividing by $m$ has all point separations at least one.
Hence in any component $3s-e\ge d(s)$ by
[Harborth's contact bound, Theorem 1 here](https://arxiv.org/pdf/2209.09800v2#page=1).
Each component has diameter $O(m\sqrt n)$: a nonsingleton has
outer face walk length $h$ in edges with $e\le3s-3-h$ by
Euler, counting bridges twice. This walk visits both diameter
endpoints within the component, so its diameter is at most $hm/2$.
Use (1) and nonnegativity of individual deficits.

Let $Z\subseteq B$ be the union of **whole trees** of the shortest
graph on $B$ with at least one edge to a selected component. Write
$b'=|Z|,\ e'=e_Z\le b'$. By (5), $e_B=O(\sqrt n)$;
following any such tree from its attachment therefore puts $Z$
in a bounded number of disks of radii $O(m\sqrt n)$. Thus
$|Z\cap T|=o(\sqrt n)$, $r-b'\ge-o(\sqrt n)$, and (5) outside
the trees gives
$$
                    e_B\le e'+r-b'+o(\sqrt n).
$$
Every $B$ site has at most three shortest neighbors in $V$ since
their rays lie in a strict open semicircle by its unit support. Thus
at most $C=3b'-2e'$ edges run from $B$ to the selected components.
By (4), the selected boundary components together with their edges
to $B$ contribute at most three times their population. They also
satisfy the contact bound with at most $C$ additional edges.
The unselected components, no matter how many, satisfy (4)
independently. Hence
$$
           e_U+e_{B,U}\le 3u-D_i-\max(0,D_b-C).
$$
Combining (2) and (3) yields
$$
\begin{aligned}
 9n-5N-3M
 &\ge\alpha+5q+2L+4r-3e_B+3D_i+3\max(0,D_b-C)\\
 &\ge 4b'-3e'+3D_i+3\max(0,D_b-C)-o(\sqrt n)\\
 &\ge 3D_i+D_b-o(\sqrt n),
\end{aligned}
$$
because $4b'-3e'\ge C$. This proves (6). In particular, even a
vanishing fraction of the sites of $B$ numbering on the scale
$\sqrt n$ is accounted for: their tree edges and their contacts to
selected components are not discarded as a lower-order error.
