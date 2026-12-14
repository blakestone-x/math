# Avoiding the two largest planar distances: a sharp three-vertex deletion theorem

**2665 · finite Euclidean geometry · analytic proof.**

Let $X$ be a set of $n\ge4$ distinct points in the Euclidean plane. Let $D>L$ be its two largest **distinct positive distances**, fixed in the original set. These exist: four distinct planar points cannot all be equidistant (a point equidistant from the vertices of an equilateral triangle is its center, at a different radius). Join precisely the pairs at distance $D$ or $L$ to make $G_X$. Let
$$
a_2(X)=\max\{|Y|:Y\subseteq X,\ |x-y|<L\text{ for all distinct }x,y\in Y\}
$$
be its independence number. Write $\tau_{\rm odd}(G)$ for the minimum number of vertices whose deletion leaves a bipartite graph.

**Theorem.** For all such $X$, $\tau_{\rm odd}(G_X)\le3$. In fact
$$
\boxed{\displaystyle\min_{|X|=n}a_2(X)=\left\lfloor\frac n2\right\rfloor-1},
\qquad
\boxed{\displaystyle\max_{|X|=n}\tau_{\rm odd}(G_X)
=\begin{cases}2&n=4,\\3&n\ge5.\end{cases}}
$$
The regular $n$-gon gives equality in the first formula. We make no claim that extremizers are unique.

[Adrian Dumitrescu and Zsolt Lángi, *Avoiding Distances*, v2, pp. 2 and 11, Theorem 12](https://arxiv.org/pdf/2610.24803v2#page=11) give the lower bound $\lfloor n/4\rfloor$ and upper bound $\lfloor n/2\rfloor$ for avoiding the two largest distances. In their notation our first extremum is the minimum of $g(X,\{a_{s-1}(X),a_s(X)\})$ over $n$-point sets. Both forbidden values belong to the given set, not a fixed numerical pair imposed on all sets. This is not the problem of forbidding an arbitrary pair of distances. Literature check 2026-12-14; no priority claim.

The leaf projection and some cycle-window observations come from [2659, §§2–4](https://github.com/blakestone-x/math/blob/cefa91ca22bcc99d377a10c66da571a0b06879d1/Planar-Distance-Sets/eight-distances-exact-nineteen-2659/theorem.md). We give the argument in full, with a deletion across a second-length pair, a count of angular contact spans and a simultaneous coloring of both windows. No few-distance classification or computer-assisted enumeration is required for the theorem.

## 1. Setup and a two-vertex deletion

Let $A$ consist of the endpoints of all $D$-pairs, $W=X\setminus A$, $a=|A|$ and $w=|W|$. We call a pair of length $D$ a diameter. Each point of $A$ is exposed in the full convex hull: the closed disk of radius $D$ at a mate contains the set and its tangent at the endpoint strictly separates all other sites from it. Thus any four distinct points of $A$ are in strictly convex position. All sites are within distance $L$ of each $z\in W$.

In any strictly convex quadrilateral the sum of the diagonal lengths is strictly greater than that of either pair of opposite sides, by splitting at the intersection of the diagonals and applying the strict triangle inequality twice. In particular disjoint diameters cross in their interiors. Disjoint segments of lengths $D,L$ with four strictly convex endpoints must also cross unless both diagonals of the quadrilateral have length $D$.

**Two-vertex deletion.** If $u,v\in W$ and $|u-v|=L$, delete them. Every remaining edge $xy$ of $G_X$ crosses $uv$ strictly.

Indeed $u,v$ are exposed by the $L$-disks at one another. If $xy$ is a diameter, or if both $x,y$ are active, they are exposed as well. For any other $L$-edge $xy$, including mixed and all-$W$ edges, the four sites lie in the $L$-disks at $x$ and at $y$ since all four cross distances to $u,v$ are at most $L$. Thus $x,y$ are exposed at least within the quartet. In all cases the four sites are strictly convex. Noncrossing would make $xy,uv$ opposite sides with sum at least $2L$, yet the diagonals would both have length at most $L$. Hence the two open half-planes of the line $uv$ give the required coloring; remaining points on the line have no incident edge after deletion and may be colored arbitrarily. In this case $a_2(X)\ge\lceil(n-2)/2\rceil$.

From now on $W$ is independent in $G_X$.

## 2. A diameter leaf

Suppose $p$ has just one diameter mate $q$. Let $T,U$ be the points of $A\setminus\{p,q\}$ strictly on the two sides of $pq$. They partition those sites since all are exposed. Each side is independent: a diameter on that side would have to cross $pq$, and an $L$-edge there would force a second diameter at $p$ by the quadrilateral inequality.

We show that at most one $z\in W$ has $L$-neighbors on both sides. Let $t\in T$ and $u\in U$ be such neighbors of $z$, and put $n_b=b-z$ for $b=t,u$. Use $pq$ as horizontal axis. Every point other than $p,q$ projects strictly between them: this follows from membership in both closed diameter disks and distinctness from their centers. Each $n_b$ strictly exposes $b$ on $X$ by the disk at $z$. Comparing $b$ with its vertical projection, a convex combination of $p,q$, shows that the two normals have opposite nonzero vertical components.

A positive linear combination $N$ cancels those components. For $y\in(W\cup\{p\})\setminus\{z\}$ one has $|b-y|\le L$, by the definition of $W$ or because $p$ has no diameter mate except $q$. Thus
$$
2n_b\cdot(y-z)=L^2+|y-z|^2-|b-y|^2>0.
$$
Taking $y=p$ shows that $N$ is a nonzero horizontal vector directed toward $p$, a positive multiple of $p-q$. The inequality for all other $y\in W$ now makes $z$ the unique minimizer of projection onto $p-q$ among $W$. This fixed direction proves the assertion.

Delete $p,q$ and the possible single shared neighbor. Give $T,U$ opposite colors. Each remaining $W$-site has neighbors on at most one side, so can be given the opposite color, or either color in case of no neighbors. This works also for an empty side.

## 3. The remaining diameter graph is an odd cycle

Suppose every vertex of the diameter graph on $A$ has degree at least two. Take any cycle in it. Removing two successive cycle vertices leaves a path which alternates between the open sides of their line by disjoint diameter crossing. If the cycle had even length, the two sides would have equal numbers of the other cycle vertices; each cycle edge would join opposite positions in the convex order of those vertices. Each vertex has only one such opposite, impossible. Thus every cycle is odd.

No edge can have both ends outside the chosen cycle: its line would separate both ends of every cycle edge, two-coloring an odd cycle. A chord joining nonconsecutive cycle vertices would create two cycles of different parity using the two paths of the odd cycle; so would a path of length two between different cycle vertices through an outside point. Consequently each additional active vertex could have degree at most one. Hence the entire active graph is our single odd cycle.

Put $a=2m+1$ and enumerate $A$ in counterclockwise convex order as $p_0,\ldots,p_{2m}$, indices modulo $a$. The same alternating-path argument gives $m$ and $m-1$ other sites on the two sides of any cycle edge. Its endpoints therefore differ by $\pm m$ in this order, and all such pairs are diameters by degree two.

## 4. Mixed contacts, including skipped active vertices

This lemma works for any $a\ge3$, independently of the cycle assumption. Order $A$ around its strictly convex hull. A mixed contact is a pair $(p_i,z)$, $z\in W$, of length $L$. Let $I_z$ be the set of indices of contacts with $z$, and $b$ the number of $z$ with $I_z\ne\varnothing$.

**Angular span lemma.** For each nonempty $I_z$ there is a forward cyclic interval of $s_z+1$ consecutive active indices containing it, with
$$
0\le s_z\le a-1,\qquad \sum_{z:I_z\ne\varnothing}s_z\le a.
\tag{1}
$$
In particular there are at most $a+b$ mixed contacts. The cost $s_z$ counts all forward steps of the interval, even if some indices along it have no contacts.

**Proof.** For a mixed contact the unit vector $v=(p_i-z)/L$ strictly maximizes the scalar product at $p_i$ among $A$ and strictly minimizes it at $z$ among $W$. These facts follow respectively from the closed $L$-disk about $z$ containing $A$, and the closed $L$-disk about $p_i$ containing $W$, by tangency. In particular different contacts have different directions.

Sort all contact directions around the circle. For a strictly convex polygon the directions strictly maximizing at each vertex form the open arc between the outward normals of its two incident edges containing the directions in their positive cone. These arcs occur in polygon order: the outward edge normals turn through the consecutive exterior angles. Hence the active indices in our list advance weakly in cyclic order, making one circuit when two or more different active sites are touched and omitting untouched sites. More explicitly, between each direction and the next, including the closing transition, charge the forward index difference modulo $a$ in $\{0,\ldots,a-1\}$. If at least two active sites occur, the charges sum to $a$, because their distinct blocks occur once in convex order. If at most one occurs, every charge is zero.

Each fixed $z$ also occupies one contiguous cyclic block of the direction list, now by minimization on $\operatorname{conv}(W)$ (equivalently maximization on its negative). Only exposed points can occur. For a segment hull the two strict minimizer sets are open semicircles; for a singleton all directions minimize there. If only one nonempty block occurs, cut it anywhere, retaining all its entries once. If there are several, cut between blocks so none is split. Within each block take $s_z$ to be the sum of its internal transition charges. These charges are disjoint between blocks. Starting from the first active index of that block, the forward interval of $s_z$ steps contains all the others; if necessary one can truncate to $a-1$ steps, which already cover the whole cycle. Either way (1) holds. The empty-contact case has no charges. This proves the lemma.

## 5. Deleting three vertices on a cycle

For $a=3$, just delete all of $A$. For $a=5$, there must be two active vertices with no common $L$-neighbor in $W$. To see this, suppose every pair has a common neighbor and select one such neighbor for each of the five diagonals of the convex pentagon. Two crossing diagonals must be assigned the **same** neighbor. Otherwise the four chosen mixed contact directions alternate in the two different $W$ labels by the cyclic order of the four active endpoints, contrary to the block property in Section 4. The crossing graph of the five diagonals is connected: the diagonal $[p_i,p_{i+2}]$ crosses $[p_{i+1},p_{i+3}]$ for every $i$. Thus all five active vertices would lie on one circle of radius $L$ around a single $W$-site.

At each vertex there are two distinct diameter neighbors on this circle, so the chord length $D$ is not antipodal and gives two fixed angular displacements $\pm\psi$. Following the cycle without backtracking uses the same signed displacement at each step and visits five distinct points before returning. This orbit is a regular pentagon. Its side $2L\sin(\pi/5)>L$ is strictly less than the diameter, impossible by the definition of $L$. This proves the required pair exists. Keep that pair, giving it opposite colors, and delete the other three active vertices. All of $W$ can then be colored since none touches both retained vertices.

Suppose now $m\ge3$. Two observations will suffice.

**Windows.** Any $m-1$ consecutive active vertices are independent in $G_X$. By rotation consider indices $0,\ldots,m-2$. Their shorter cyclic pair separations are below $m$, and any $L$-pair there would be disjoint and noncrossing with the diameter $[p_{m-1},p_{2m-1}]$. One of the forced diameter diagonals would join a window index to $m-1$, of step at most $m-1$, impossible.

**Short contacts.** Each $I_z$ lies in some three successive positions. Otherwise consider two contacts at cyclic separation $k$ with $3\le k\le m$, rotated and ordered as $0,k$. The diameter $[p_2,p_{m+2}]$ strictly separates $p_0$ from $p_k$. From those two sites to the endpoints of the diameter the cyclic steps are $2,m-1$ and $k-2,m+2-k$, all between 1 and $m-1$. Thus none of these four pairs is a diameter. For either $x=p_0$ or $x=p_k$, the four sites $x,z,p_2,p_{m+2}$ are strictly convex: the active vertices are exposed, and the $L$-disk at $x$ contains both diameter endpoints and exposes $z$ in this quartet. The contact $xz$ must cross the diameter since noncrossing would require a diameter at $z$. But $z$ cannot be strictly opposite both separated sites. Hence all contact indices have pairwise cyclic separation at most two. Translate one index to zero and use representatives in $[-2,2]$. A span of three or four would give cyclic separation at least three, also when $a=7$. This proves the observation, trivially including empty and singleton supports.

Call a position $i$ straddled if some $I_z$ contains both $i-1$ and $i+1$. A given $z$ can straddle at most one position by short contacts, and then costs at least two steps in (1) in either cyclic direction. At most $\lfloor a/2\rfloor$ positions are straddled. Rotate to an unstraddled position zero and delete
$$
p_0,\quad p_m,\quad p_{m+1}.
$$
The remaining active vertices have two independent windows, with indices $1,\ldots,m-1$ and $m+2,\ldots,2m$. A contact set cannot meet both: across the double deletion the closest indices differ by three, and across the single deletion the only pair of separation at most two is $2m,1$, which would straddle zero. Give these windows opposite colors and color every $W$-site opposite its touched window, arbitrarily if neither is touched. This proves the three-vertex bound.

## 6. Sharpness of both constants

With no restriction on $w$ (including $w=a$), one color class after deletion has size at least $\lceil(n-3)/2\rceil=\lfloor n/2\rfloor-1$. For a regular $n$-gon, identify vertices with $\mathbb Z/n$. Chord length is strictly increasing with cyclic step up to $\lfloor n/2\rfloor$. The directed differences realizing the two forbidden distances therefore form a cyclic interval $J$: for $n=2r$ they are $r-1,r,r+1$; for $n=2r+1$ they are $r-1,r,r+1,r+2$. This includes $n=4,5$.

For any nonempty independent set of indices $S$, the sumset $S+J$ is disjoint from $S$. Its size is at least $|S|+|J|-1$: start with a translate of $S$, then add one successive translate at a time. Each intermediate union $B$ grows to $B\cup(B+1)$, strictly larger unless $B$ is empty or the whole group, since translation by one generates it. Neither exception is possible inside $S+J$. Thus $2|S|+|J|-1\le n$, giving $|S|\le r-1$ in either parity. This proves the sharp independence formula.

In a regular odd $n$-gon with $n\ge5$, a bipartite induced subgraph has at most $2a_2(X)=n-3$ vertices by its two color classes. For even $n\ge6$ add the center to a regular $(n-1)$-gon of circumradius one. Both top lengths of that polygon exceed 1: for odd order $j\ge5$ the second is $2\sin((j-3)\pi/(2j))\ge2\sin(\pi/5)>1$. The center is therefore isolated in $G_X$, and three deletions remain necessary in the polygon. When $n=4$, deleting two always suffices and a square gives the complete graph, proving the remaining assertion.

## 7. A refined bound when the diameter graph is a cycle

The following application uses (1), not just bipartiteness. If the diameter graph on $A$ is a cycle of length $a=2m+1\ge7$, then $W$ is automatically independent. Indeed any $W$–$W$ edge would, by Section 1, leave that odd cycle in a bipartite graph. Of the $a$ windows of $m-1$ active vertices, a site $z$ with nonempty support disqualifies at most $s_z+m-1$ windows: a window meeting its containing interval must start between $m-2$ steps before the interval and the last index of the interval, inclusively, allowing wraparound. Thus there are at most $a+(m-1)b$ incidences of a window with a distinct $W$-neighbor. Choose a window at or below the average and append all its nonneighbors in $W$. This gives
$$
a_2(X)\ \ge\ m-2+w-\left\lfloor\frac{(m-1)b}{2m+1}\right\rfloor,\qquad b\le w.
\tag{2}
$$
In particular at $m=5,w=8$ the eleven four-vertex windows use at most $11+4\cdot8=43$ incidences, so one loses at most three isolates. It gives an independent set of size at least nine, one better than the universal bound.

**Application to nineteen-site eight-distance sets.** Consider a set $X$ of nineteen points with at most eight distances other than the known filled triangular-lattice hexagon of side two, up to similarity. The classification inputs in this paragraph are separate from the theorem above.

* There is no fourteen-point subset with at most seven distances by [2649, Proposition C][p2649], and no nine-point subset with at most six by the full table in [2533][p2533]. Indeed all eight distances are present by the first exclusion, and the second table contains just one nineteen-point eight-distance example with such a core. The filled hexagon has that core: the triangular subarray $(i+j/2,\sqrt3\,j/2)$ with $-1\le i,j\le1$ integral lies in the hexagon and its nonzero squared differences lie in $\{1,3,4,7,12\}$. These exclusions imply $a_2(X)\le8$ and that every single distance graph has minimum vertex-cover size at least six (removing five sites would leave fourteen). In particular $a_2(X)=8$ by the theorem.
* The hull has at most fifteen vertices, by the hull argument of [2649, §1][p2649], which for this step needs only $n>17$. Indeed equality in the convex lower bound at 16 or 17 vertices forces a regular 16- or 17-gon or a regular 17-gon minus a vertex, in each case leaving no room for an additional point at the eight allowed distances. Hence $a\le15$. By [Amit and Claude, Lemma 8(3)](https://hexagonmath.org/pdf/2610.00534v3#page=7), the active diameter graph has a cover of size at most $\lfloor a/2\rfloor$ unless it is a single odd cycle, when the cover number is $(a+1)/2$. Thus the only single-cycle possibilities are orders 11, 13 and 15. The order 11 case is excluded by (2).
* Even a subcycle of order 13 or 15 is impossible. On its vertices alone the diameter is still the full $D$. There are no extra diameter chords on those vertices, by the even-cycle obstruction in Section 3. The induced set therefore satisfies [2654, Theorem 1][p2654] with $m=6$ or 7, since it determines at most eight distances. It must be regular. Each additional point preserves the diameter; if noncentral it creates at least $a'-2>8$ distances together with that polygon by the **one-point lemma** in [2654, §5][p2654], where $a'$ is the subcycle order. Only one center could be added, not enough for nineteen sites.
* Consequently $12\le a\le15$ and the active graph has a leaf. There is no $W$–$W$ edge, since Section 1 would give $a_2(X)\ge9$. For every leaf cut in Section 2, there must be a shared isolate: otherwise deletion of just the leaf and mate would give a bipartite graph on seventeen vertices. After deleting also the shared isolate, both displayed color classes must have size eight. This is a necessary condition, not a classification of the remaining leaf cases.

This application does not prove uniqueness of the nineteen-site example or resolve any all-orders rare-distance conjecture.

[p2649]: https://github.com/blakestone-x/math/blob/0fb5c6b119fad4c93dedb45e303f056b3084377a/Planar-Distance-Sets/eight-distances-at-most-twenty-2649/theorem.md
[p2533]: https://github.com/blakestone-x/math/blob/0fb5c6b119fad4c93dedb45e303f056b3084377a/Erdos-132-convex-lattice/nine-site-six-distance-core-closure-2533/theorem.md
[p2654]: https://github.com/blakestone-x/math/blob/c74805f3d4ff506f6e58580452bca75a93d387bc/Planar-Distance-Sets/wei-cycle-two-spare-distances-2654/theorem.md
