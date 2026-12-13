# Exact sharpness and equality in the diameter-matching support budget

Let a finite set of $n$ distinct planar points have at least two
distinct distances. Normalize the second largest to one; write
$D>1$ for the diameter, $\nu$ for the maximum number of
vertex-disjoint diameter pairs, and $N$ for the number of unordered
unit pairs. Partition the sites into the diameter endpoints $A$,
the other sites $B$ having a unit neighbor anywhere, and the rest
$I$, of sizes $a,b,i$ respectively.

The [matching budget](../diameter-matching-support-budget-1964/theorem.md)
(1964) proves $N-b\le5\nu$, with $a+i\le5\nu-1$ if $N>n$.
The [asymptotic example](../sharp-diameter-matching-support-budget-1966/theorem.md)
(1966) has $\nu=m+1$ and $N-b=5m+2=5\nu-3$.
Here we obtain equality at every $\nu\ge2$, including even $\nu$,
and describe all equality cases. The comparison concerns these
two results, not a claim about priority.

## 1. Statements

For prescribed $\nu\ge1$, allowing the order to vary,
$$
 \max(N-b)=F(\nu):=
 \begin{cases}
 4,&\nu=1,\\
 5\nu,&\nu\ge2.
 \end{cases}
$$
Among configurations with $N>n$ the exact maximum of $a+i$
is $F(\nu)-1$.

For $\nu\ge2$ equality in the first bound has the following
characterization. Use only the nonisolated part of the diameter
graph and let $e$ count unit pairs within $A$. Then exactly one
of these two alternatives is required:

1. There are $\nu$ disjoint stars, each with at least two leaves,
   and $e=2\nu$.
2. There is a bare five-cycle and $e=5$; thus $A$ is a regular
   pentagon and $\nu=2$.

In either alternative the following additional conditions are
required. The intersection $K$ of the closed unit disks centered
at the sites in $A$ has interior, and **every** corner of $K$
is present among the sites. Here a corner means a point of $K$
tight at two or more disks. These conditions together with either
alternative are also sufficient. In particular there are no unit
pairs outside $A$ with both ends outside $A$ in any equality case.
Equality in the second bound (under $N>n$) requires and suffices
that $N-b=F(\nu)$ and $N=n+1$.

For any list of $\nu\ge2$ star sizes as in (1), every $b\ge3\nu$
and every $i\ge0$ are attainable simultaneously with equality
in the first bound. In particular two leaves per star, $b=3\nu$
and $i=2\nu-1$ give
$$
                   n=8\nu-1,\qquad N=8\nu .
$$

## 2. Equality restrictions

We use the pruning and estimates of 1964 §§1–3. Remove from $A$
all the strict inner mates in every fan of diameter neighbors
(in angular order, retain both extremes). Denote the remaining
induced graph by $H$ and its order by $T$. The removed sites
are leaves, the remaining degrees are one or two, and each
original component of at least two edges retains at least three
vertices. There are two possibilities:

* The diameter graph on $A$ is a forest. Then $H$ is a union
  of paths; let $k$ be the number of its paths with at least
  three vertices.
* The graph on $A$ is connected and $H$ is a cycle. Put $k=0$.

For $a\ge3$, (1) of 1964 states
$$
                          N-b\le2T-k.                       \tag{1}
$$
These uses of 1964 include $b\le1$. In the forest case a path of
order $t\ge2$ satisfies
$$
                  2t-[t\ge3]\le 5\lfloor t/2\rfloor,
$$
with equality only for $t=3$. Summing uses a matching of $H$,
thus also one of the original graph. For equality at $5\nu$
each path must be a three-vertex path. Only the original pivots
can have had strict inner mates removed, and every such pivot
still has degree two. Hence the original components were stars
as claimed.

In the cycle case $2T\ge5\nu\ge5\lfloor T/2\rfloor$ requires
$T=3$ or $5$. For $\nu\ge2$, $T=3$ cannot give equality.
If $T=5$, equality requires $\nu=2$; any removed leaf would
give an extra matching edge by using the leaf and its pivot
together with two edges on the other four cycle sites.
Thus the cycle must be bare.

For these two candidate types let $q$ be the number of pairs of
active polygon gaps occupied by unit pairs within $B$, called
cuts. By [1878 §1 (1)](../second-distance-excess-top-gap-1878/theorem.md),
$$
                         e\le a-L-2q,\qquad
           L=\sum_P\max\{0,\#\text{ leaf neighbors of }P-1\}.
$$
For the stars $a-L=2\nu$ and $T=3\nu$; for the cycle $a-L=T=5$.
In either case $a-L+T=5\nu$.

Here are the needed details of the complementary inequality
$$
                            N-b\le e+T+q.                    \tag{2}
$$
It is immediate for $B$ empty. A point of $B$ cannot be tight
at an inner mate removed from a fan, since the unit disk about
that point contains the fan extremes and hence strictly contains
the open short diameter-radius arc between them: a disk of
radius $1<D$ clips that circle by an arc shorter than a
semicircle. Thus if $K$ is a singleton, $b\le1$ and in fact
$N-b\le e+T-1$. An empty $K$ admits no inactive site.
For $K$ with interior use the
[fixed endpoint proof](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
(2255 §§2–4) on $A\cup B$. There are $T$ corners, each with
two tight centers. Every occupied cut group contributes at most
three above one pair per participating site, and consumes two
distinct corner opportunities which cannot be counted outside
that group. Thus the excess above $e+b$ is at most
$3q+(T-2q)=T+q$, as asserted. Here $q$ counts **actual**
cut groups, not all geometrically available groups.

Combining gives $N-b\le5\nu-q$, so equality requires $q=0$,
$e=a-L$, interior of $K$ and all $T$ corners selected.
Conversely, if $e=a-L$ then $K$ has diameter strictly below
one whenever nonempty. Indeed if it had two points at least
one apart, by convexity we could select a pair exactly one
apart in $K$ and add just that pair to $A$. Neither point
belongs to $A$ since each active site has a diameter mate;
the diameter graph is unchanged and one is still the second
distance. This contradicts $e\le a-L-2q$ with $q\ge1$.
Hence all corners selected with the stated active data give
$N-b=e+T$ as desired. A bare five-cycle with $e=5$ is regular:
its five diameters are the diagonals in convex order (a side
could not cross the disjoint edges), so all five sides have
length one and all interior angles agree by the cosine law.
The regular pentagon does realize the alternative: its
circumradius $1/(2\sin(\pi/5))$ is less than one, so its
center belongs to the interior of $K$ and we can take all corners.

## 3. Constructing all the star types

Take $h=\nu\ge2$. Choose $\alpha$ between $0$ and $\pi/(2h)$
as specified below, and set
$$
 \beta=\alpha/2,\qquad x=\frac{\pi/2-\alpha}{h-1},\qquad
 R=\frac{1}{2\cos\alpha},\qquad s=\frac{1}{2\cos(\alpha-\beta)}.
$$
Use $h$ hubs of radius $R$ at angles $2jx$, $0\le j<h$,
and two leaves for each, at radius $s$ and angles
$\pi+2jx\pm\beta$ about the same origin.

Choose $\alpha$ so that
$$
                     R^2+s^2+2Rs\cos(2x-\beta)=1.            \tag{3}
$$
The left side is continuous on the closed parameter interval.
At zero it equals $\cos^2(\pi/(2h-2))<1$. At $\pi/(2h)$
we have $x=\alpha$, so the left side is
$$
 (R\cos\alpha+s\cos(\alpha-\beta))^2+
 (R\sin\alpha-s\sin(\alpha-\beta))^2
      =1+\tfrac14(\tan\alpha-\tan(\alpha-\beta))^2>1.
$$
Thus a root exists strictly inside, including for $h=2$.
We do not need uniqueness. Now $0<\beta<\alpha<x$, and the
hubs and leaves respectively span arcs of widths
$\pi-2\alpha$ and $\pi-2\alpha+2\beta$, both below $\pi$.
Each row has distinct sites and its two extreme sites alone
realize its largest chord, exactly one in either row.
The radii are distinct and less than one.

For any hub and leaf from different indices, the absolute
deviation from antipodality is
$|2(j-k)x\pm\beta|$, between $2x-\beta$ and
$\pi-2\alpha+\beta<\pi$. Equality at the lower bound occurs
once for each ordered pair of adjacent indices, hence $2h-2$
times. By (3) precisely these mixed nonspoke pairs have length
one; the others are shorter. Each spoke has
$$
                   D^2=R^2+s^2+2Rs\cos\beta>1
$$
because $\beta<2x-\beta$. The diameter graph is therefore
exactly the $h$ two-leaf stars, with $e=2h$. The origin
belongs to the interior of $K$.

To prescribe larger stars, place any required additional distinct
leaves in the open short $D$-arc at the hub between its existing
extreme leaves. Neither the unit pairs nor $K$ change. In fact
each other site except the hub, including any previously inserted
leaf, is at distance at most one from each extreme; its unit disk contains the
open arc strictly by the same circle clipping argument as above.
The same applies to every point of $K$. The new leaf cannot
coincide with an old site, since only leaves of this same hub
are at distance $D$ from it and duplicate choices are excluded.
Applying the argument one leaf at a time justifies the full
simultaneous construction.

There are $T=3h$ corners. By §2 the whole $K$ has diameter
less than one. Insert the corners, then any further desired
distinct noncorner sites on positive boundary arcs (each
tight at exactly one active disk), and any desired distinct
sites in the interior. They yield exactly $b\ge3h$ supported
and $i\ge0$ unsupported sites, without new diameter endpoints,
new lengths above one, or cuts. This proves sharpness for all
the prescribed star sizes.

## 4. The matching-one exception

If $\nu=1$, pairwise intersecting graph edges give either a star
(including a single edge) or a triangle: a third edge missing
the common vertex of two incident edges must join their other
ends and precludes any further edge. For a star with at least
two leaves, $T=3$, $a-L=2$. Only the two angularly extreme
leaves can be at distance one, by strict chord order on a
short fan. A cut has to cross every diameter, so it separates
the hub from all its leaves and $q\le1$. If a cut exists,
two leaves at distance one would form a unit segment on the
same side of the cut line; that segment and the cut would
be disjoint noncrossing unit pairs with all four cross lengths
at most one, impossible by the diagonal sum argument (both
pairs have strictly exposed endpoints). Thus $e+q\le1$
and (2) gives $N-b\le4$. For a triangle $T=3$, $e=0$, and $q=0$
since a cut would cross all three diameters, separating their
ends into two classes. For a single edge $T=2$, $e=0$,
and $q\le1$ (the segment convention of 2255), again giving
at most three. Formula (2) uses the same proof for all these
cases, with the singleton and empty exceptions as above.

Take a two-leaf star with hub $(0,1)$ and leaves
$(\pm1/2,0)$, so $D=\sqrt5/2$, $e=1$ and $(0,1/2)$ is
strictly inside $K$. All three corners may be added, with
no cut: $e+q\le1$ forbids any unit pair in $K$ by the
same two-point insertion argument as in §2. This gives $n=6$, $N=7$, $N-b=4$.

Finally $a+i=n-b\le N-b-1\le F(\nu)-1$ under $N>n$.
The equality conditions are exactly equality in both steps,
and the constructions give them for every $\nu$. $\square$

## Verification

Run `python3 verify.py` with the standard library.
The checks use rational signs for a two-star specialization
of (3), exact symbolic angle coefficients for the extremal
chord counts, and finite integer checks of the matching bounds.
The construction and classification for all orders are analytic.
