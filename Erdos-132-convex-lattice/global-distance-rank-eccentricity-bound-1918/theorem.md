# A global distance-rank bound by high and low eccentricity

Let $S$ consist of $n$ distinct points in the Euclidean plane. Write
$d_1>d_2>\cdots$ for the realized positive distances and $m_k$ for the
number of unordered pairs at distance $d_k$. This argument uses only
the [sharp pinned theorem](../sharp-pinned-rank-degree-1912/theorem.md)
and elementary disk geometry.

**Theorem.** For every realized rank $k\ge3$,
$$
                  m_k\le \tfrac32(k-1)n .
$$
The same proof recovers $m_k\le kn$ in convex position for $k\ge2$.
The first bound counts a *single* rank, not the sum of a prefix.

For comparison, Morić and Pritchard,
[Counting large distances in convex polygons](https://arxiv.org/pdf/1103.0412),
page 1 and references [6,7], record the general $2kn$ bound of
[Vesztergombi (1987)](https://doi.org/10.1016/0012-365X(87)90027-6)
and the convex $kn$ bound of
[Vesztergombi (1985)](https://doi.org/10.1016/0012-365X(85)90162-1).
The general bound above is smaller than that classical benchmark.
The convex statement is included to explain the argument, not as a
new claim. We make no best-known or priority assertion, and do not
obtain a rare rank from this upper bound.

## 1. Two kinds of high pin

Fix $k\ge2$, let $g=k-1$, $d=d_k$, and write $G$ for the sites incident
to a distance strictly greater than $d$ and $J=S\setminus G$. Set
$a=|G|$, $j=|J|$. Let $T$ be the subset of $G$ having at least one
$d$-neighbor in $J$, $t=|T|$. Let $U$ be the union of $T$ with all
sites of $G$ on the boundary of the convex hull of $S$, and $u=|U|$.
If the set is collinear all points count as boundary points.

Each $X\in G$ sees at most $3g$ targets of $G$ at $d$. Indeed the only
way to exceed this in the cited pinned theorem would make $X$ the
center of the complete regular example with no extra sites, so its
eccentricity would be $d$.

**At $X\in U$ the bound improves to $2g$.** All rays from $X$ to
other sites lie in a common closed semicircle. For a hull boundary
site this is the supporting-line property. For $X\in T$, take a
$d$-neighbor $Z\in J$. Then the entire set lies in the closed disk
of radius $d$ centered at $Z$, so its tangent at $X$ supports $S$.

Order all $G$ targets at distance $d$ by angle in that semicircle.
If there are any, take a median target $Y$ and a site $P$ with
$|YP|>d$. Then $P\ne X$. Its ray also lies in the semicircle,
and the distance from $P$ to a target increases strictly with the
absolute difference of its argument from that of $XP$, since these
differences are in $[0,\pi]$. On at least one of the two inclusive
halves starting at $Y$ this distance is strictly increasing. This
half therefore contains at most $g$ targets; it contains at least
half the total. This proves the improvement. In particular, writing
$E_{GG}$ for the number of $d$-edges in $G$,
$$
                 2E_{GG}\le 3g a-g u.                     \tag{1}
$$

## 2. Edges meeting the low set

**Cross edges.** We claim $E_{GJ}\le t+j$. For $j\le1$ or $t\le1$
the bound is immediate. Otherwise intersect the closed $d$-disks
centered at $T$. The intersection contains $J$ and has interior
since the midpoint of two sites of $J$ is strictly inside each disk.
On each defining circle its intersection with all the disks is empty,
a singleton or a connected positive arc: the other disks impose short
arcs, which have connected intersection when they have a common point.

The positive arcs cover the boundary, since a finite set of singleton
constraints cannot fill any open boundary interval. Circles that meet
cross transversely, by equal radii and the interior condition. Thus the
positive arcs can touch only at endpoints. They form a cyclic list
on the simple closed boundary, with exactly two meeting at a transition.
Consequently the contacts of sites of $J$ with positive arcs number
at most $j$ plus the number of positive arcs, the latter accounting for
all possible transitions. Singleton constraints add at most one contact
apiece. This proves the claim, even at multiple ties.

**Low-low edges.** The $d$-graph on $J$ is a forest. To see this,
suppose a simple cycle with $s$ vertices exists. Intersect their
$d$-disks, which contain the whole set $S$. As before there is
interior. Every circle carries a positive arc since it contains its
two cycle neighbors on the boundary. Hence there are exactly $s$
transitions. All cycle vertices are transitions by their two incident
edges, so there are no others.

A diameter of this compact intersection cannot be longer than $d$:
otherwise neither end could be a cycle vertex, so one end $Y$ lies
on an open arc of center $P$. For the other end $Z$, the distance
to $Z$ on that circle has a local maximum at $Y$, forcing $Y-P$
and $Z-P$ to point oppositely. Yet for a cycle neighbor $Q$ of $P$
and either $W=Y,Z$, the constraint $|WQ|\le d=|PQ|$ gives
$$
                  2(W-P)\cdot(Q-P)\ge |W-P|^2>0.
$$
This contradiction would bound the diameter of $S$ by $d$, impossible
at $k\ge2$. Thus $E_{JJ}=j-c$, with $c$ the component count including
isolated sites and with $c=0$ for empty $J$.

## 3. Combining the charges

For every realized rank $k\ge2$, the resulting profile inequality is
$$
         m_k\le \tfrac32g a-\tfrac12g u+t+2j-c.          \tag{2}
$$
For $k\ge3$ we have $g\ge2$, hence $gu/2\ge t$ and
$2j\le 3gj/2$. This gives $m_k\le 3gn/2$.

If every site is on the convex hull boundary, $u=a$ and (2) gives
$m_k\le g a+t+2j-c\le(g+1)n$ already for $g\ge1$.

The ordinary bound at $k=2$ for arbitrary sets is the classical
$3n/2$ of Vesztergombi (1987), not inferred here from (2).
The profile records a separate saving from the low population:
for $k\ge3$ the right side of (2) is at most
$3gn/2-(3g/2-2)j-c$. All arguments are finite; no numerical
verification or asymptotic threshold is used.
