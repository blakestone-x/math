# The leaf term can be necessary; a component replacement

Use the [eccentricity-layer partition](../eccentricity-layer-pinned-two-contact-1909/eccentricity.md)
for a finite planar set of distinct sites and consecutive realized distances
$d<L$ below the diameter. Thus $B$ consists of sites of eccentricity
exactly $L$, $I$ of sites of eccentricity at most $d$, and $I_1$ of
the nonisolated vertices of the graph of $d$-pairs on $I$.
Put $H=B\cup I_1$ and let $c$ count the connected components of the
$d$-graph on $I_1$. Write $e_d(V)$ for the number of unordered
$d$-pairs inside a set $V$.

**Theorem.** We have
$$
                  e_d(H)\le |H|+c.
$$
This can be an improvement on replacing $c$ by half the number of
leaves of the $d$-graph on $I_1$. The additive term cannot be deleted:
equality holds for an eight-site example with $c=1$ and $d$ the third
largest distinct distance. In particular the factor $1/2$ in the
leaf-count version is sharp too. No assertion that equality occurs
for unbounded $c$ is made.

## 1. The low-site graph is a forest

In fact this fact holds at any distance $d$ strictly below the diameter.
If there is a simple cycle of $m$ vertices in $I$, intersect the closed
$d$-disks centered at its vertices. The intersection $K$ contains the
whole set, so has interior (the midpoint of two distinct sites is
strictly inside every disk). Each defining circle meets $K$ in a
connected short arc: every other disk cuts that circle in an arc
of width less than a semicircle, and intersecting such arcs with a
common point preserves connectedness. Each of the $m$ arcs is
nondegenerate, since its two cycle neighbors belong to it. Distinct
circles cross transversely wherever they meet, by the interior
condition and equal radii. Thus the arcs can meet only at endpoints.
They cover the boundary of $K$, a simple closed curve, so there are
exactly $m$ junctions. Each cycle vertex is one, as it lies on its
two neighbors' circles. Hence there are no other junctions.

If $K$ had diameter greater than $d$, neither end of a realizing
pair could be a cycle vertex. At a smooth end $Y$ on an arc centered
at $P$, distance to the other end $Z\ne P$ must have a local maximum,
so $Y-P$ and $Z-P$ point oppositely. But for a cycle neighbor $Q$
of $P$ and either $T=Y,Z$,
$$
             2(T-P)\cdot(Q-P)\ge |T-P|^2>0
$$
by $|TQ|\le d=|PQ|$. This contradiction would force the entire
site set to have diameter at most $d$. Thus the graph is a forest.

## 2. A tree sends at most four edges into B

Use the two-extremes result in the cited transfer. In an ordered list
of at least three $d$-neighbors in $H$ at any pin, all directions lie
in an open semicircle, and only extremes can be in $B$. Also, if a
middle site $Y$ is in $I_1$, its only possible $I$-neighbor at $d$
is the pin itself. Indeed if some other $P\in I$ were at $d$ from
$Y$, its $d$-disk would contain the bracketing targets strictly on
either side of $Y$ on the pin's circle. The feasible directions on
that circle form a closed arc shorter than a semicircle (possibly
a singleton), forcing strict containment of $Y$ in that disk. In
particular any target having two or more $I$-neighbors is extreme.

We also use a second form of this argument. If $Y$ is bracketed
at a pin by two targets in $I$, then $Y$ cannot send a $d$-edge to
any site other than the pin. For such an edge to $T$, the $d$-disk
at $T$ contains both bracketing targets because they are in $I$;
as above it must contain $Y$ strictly.

Call vertices of degree at least two in a fixed tree on $I_1$ its core.
The induced core is connected if nonempty, and has maximum degree
two by the extreme-target rule. Thus it is a path, allowing a singleton.

* With empty core the tree is just an edge. Each end can have at most
  two neighbors in $B$.
* With singleton core the tree is a star. The center can send at most
  two edges to $B$. Only the two extreme leaves in the list of its
  $I$-neighbors can send any such edges, by the bracketing observation.
  Each sends at most one since its core neighbor must be extreme.
* In a longer core path, every internal vertex already uses both
  extreme positions on core neighbors; any incident leaf is bracketed
  by those two and sends no edge to $B$. At each end of the path the
  unique core neighbor uses one extreme, leaving at most one edge from
  that end to $B$. Among its incident leaves, only the one at the
  other extreme of the $I$-list can send any edge to $B$, and again
  sends at most one.

Here with a list of one or two sites the extreme-position counts just
mean the trivial capacity of two. The tree bound follows in every case.

Write $u$ for the number of $d$-edges from $I_1$ to $B$. We have proved
$u\le4c$. Each pin in $B$ has at most two neighbors in $H$ by the cited
result, so $2e_d(B)+u\le2|B|$. Consequently
$$
 e_d(H)=e_d(B)+u+|I_1|-c\le |H|+u/2-c\le |H|+c.
$$
The forest also gives $2c$ at most the leaf count.

For example the improvement in the upper bound is strict for the sites
$(0,0),(1,0),(99/101,\pm20/101),(399/401,40/401),(2/5,\pm3/5),(1/2,1/2)$:
the first five induce the unit star with four leaves, the last three
have lengths $6/5,\sqrt{122}/10,\sqrt2/10$, and every pair between
the two lists has length below one (squared distances at most
$(3/5)^2+(4/5)^2$ with at least one strict coordinate bound).
Thus $c=1$ instead of half the leaf count $2$.

## 3. An exact obstruction to removing the additive term

Take $d=1$ and put
$$
 r=(\sqrt3-1)/2,\quad h=\sqrt{1+3r^2}-1/2,\quad
 L=\sqrt{1+4r^2}.
$$
Use the following eight sites, with signs independent:
$$
 (\pm1/2,0),\qquad (\pm r,\pm1/2),\qquad (0,\pm h).
$$
The first pair forms $I_1$, the middle four form $B$, and the last
two are the diameter endpoints. To verify this, note
$0.36<r<0.37$, $0.67<h<0.70$, $1.23<L<1.25$ by squaring.
The diameter is $2h>L$. Within the middle rectangle the two
diagonals have length $L$, its two vertical sides length one, and
its horizontal sides length $2r<1$. Each last-site to opposite-row
rectangle distance has square $r^2+(h+1/2)^2=L^2$; on the same
side it is strictly below one. Last-site to first-site distances
have square $1/4+h^2<1$. Each first site sees the two rectangle
vertices across the vertical axis at one since $(1/2+r)^2+1/4=1$;
its two remaining rectangle distances are smaller. Finally the first
pair has length one.

This exhausts the pairs: $D=2h$ occurs once, $L$ six times and
$d=1$ seven times. All seven $d$-edges lie in $H$, which has six
vertices, and its $I_1$ tree is a single edge with two leaves.
The second length occurs less than eight times; this example only
tests the induced-graph bound, not the Erdős–Pach conjecture.
