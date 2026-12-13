# Common-turn paths with an unmarked three-step chord and unit cuts

Let $N$ distinct planar points have largest and second-largest
distinct distances $D>1$ and one. Suppose their entire diameter
graph, apart from isolated vertices, is the path
$P_0,\ldots,P_{L-1}$ in graph order, $L\ge6$. Assume that:

* every two-step chord has the same length $z<1$;
* no three-step chord has length one;
* there is at least one unit pair of diameter isolates (a cut).

Write $\mu$ for multiplicity on unordered pairs, and $m$ for the
minimum distance.

**Theorem.** We have $\mu(1)\le N+1$. If $\mu(1)>N$ then
$\mu(m)\le N$. Thus two distinct distances occur on at most $N$
pairs each, since $\mu(D)=L-1$. The number of cuts, the minimum
gap and the number of other sites are unrestricted. No claim
is made here for marked three-step chords or unequal turns.

## 1. Geometry and scale

Call the diameter endpoints active. They are strictly exposed by
diameter disks at their mates. Disjoint diameters cross by the
strict diagonal-sum inequality. Hence in every four successive
path sites the first and last are on the same side of the middle
edge. The consecutive triples have the same orientation and the
common two-step chord fixes the signed turn up to reflection.

Set
$$
 \theta=2\arcsin(z/(2D))<\pi/3,\qquad
 \phi=\theta/2,\qquad Q=\pi/\theta,\qquad
 \rho=D/(2\cos\phi).
$$
The path is congruent to the walk with phases $j(\pi-\theta)$
on the circle of radius $\rho$: this has the required edge
lengths and signed turns. Its step-$j$ chords are
$$
 s_j=2\rho|\sin(j\phi)|\quad(j\text{ even}),\qquad
 s_j=2\rho|\cos(j\phi)|\quad(j\text{ odd}).
$$
For $e_*=2\lfloor(L-1)/2\rfloor$ we have $Q>e_*+1$:
starting at $Q>3$, for each even $j=4,6,\ldots,e_*$ the
preceding $Q>j-1$ gives $j\phi<\pi/2+\phi$. Since $s_j<D$,
we obtain $j\phi<\pi/2-\phi$. Thus $Q>5$, and the odd chords
at steps at least three are at most $s_3<1$.

In fact $D<5/4$. For $Q\ge7$ use
$s_3=D(2\cos\theta-1)<1$, giving
$D<1/(2\cos(\pi/7)-1)<5/4$. For $5<Q<7$ use $s_4\le1$:
$$
 D\le\frac{\cos\phi}{\sin(4\phi)}
 <\frac{\cos(\pi/14)}{\sin(4\pi/14)}
 =\frac1{2\cos(\pi/7)-1}<\frac54,
$$
as $\pi/14<\phi<\pi/10$. The cosine bound follows since
$8x^3-4x^2-4x+1$ vanishes at $\cos(\pi/7)$, is increasing
on $[\sqrt3/2,1]$ and is negative at $9/10$.

The active circular order has two blocks: the even indices at
angles $-j\theta$ and odd indices at $\pi-j\theta$. The $L-2$
gaps within the blocks have size $2\theta$ and join
$P_{j-1}$ to $P_{j+1}$ (seams). Two ordinary gaps separate the
blocks. These are all positive by the bound on $Q$.

## 2. What a cut permits

Every isolate lies in $K$, the intersection of the closed unit
disks about the active sites. It has interior since $\rho<1$.
Each ray from the center has its boundary point determined by
the nearest antipodal active direction: this maximizes distance
to the corresponding active site at a fixed positive radius.
Thus there is at most one double (two active supports at one)
per successive angular gap, on its antipodal bisector, and
there is no triple. In particular a seam double is at distance
$$
       t=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}
       < w=\sqrt{D^2-1/4}-\sqrt3/2
$$
from the corresponding pivot $P_j$. Indeed the supporting pair
has midpoint $-\cos\theta\,P_j$ in coordinates about the
circumcenter, and the bisecting ray is toward $P_j$. The strict
inequality follows by the increase of the difference in $z<1$.

Fix any cut $XY$. All sites lie in the two unit disks about
$X,Y$. Two further distinct sites on the same **closed** side
of $XY$ are strictly closer than one. To see this, take
$X,Y=(\pm1/2,0)$ and the sites $(u,v),(u',v')$ with
$v\ge v'\ge0$ by reflection and exchange. Both abscissas are
strictly between $-1/2$ and $1/2$. Thus
$$
       (u-u')^2+(v-v')^2
          <\max\{(u-1/2)^2,(u+1/2)^2\}+v^2\le1 .
$$
Consequently the active endpoints of each diameter lie on
strictly opposite sides. The path is connected, so the two
shores are exactly the parity blocks. This has three effects:

1. No active pair has length one. Indeed same-parity pairs
   lie on one shore, and the odd chords are either diameters
   or below one.
2. Every cut uses the *same pair* of ordinary gaps, not
   necessarily the same sites. In fact both cut endpoints
   are strictly exposed among all sites by the unit disks
   at each other, and the line through the cut splits the
   active order precisely between the two blocks. Thus each
   ordinary gap contains one of its endpoints.
3. Any double not participating in a cut has both supports
   on one shore, by the same closed-side test. It therefore
   selects a seam. There are at most $L-2$ such doubles.

## 3. The exact saturation cost

Let $c$ count all sites on cuts, not cuts themselves. There
are at most $c-1$ cuts, and the participants have at most
four unit contacts with the actives, in total. These are
the one-pair bounds of [2255 §§3–4](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
at radius one. We detail the counting to clarify the scope.

The active vertices and all participants are strictly exposed,
and the participants lie in two consecutive groups in the
two ordinary gaps. Among participants all distances are at
most one. Disjoint cuts must cross by strict diagonal sums,
so in the two forward group orders their cells form a chain
in the product order. The sum of the two indices increases
strictly along the chain, giving at most $c-1$ cuts, including
when some cut endpoints are shared.

A participant $X$ can contact only the two active ends of
the opposite gap. Indeed $X$ joined by a unit to an active
site must cross any disjoint diameter: otherwise the exchange
diagonals would sum to more than $1+D$, but the one incident
to $X$ is at most one. In the order
$X,A_1,\ldots,A_p,Y,B_1,\ldots,B_q$ restricted to a cut
and the two active blocks, an edge to $A_j$ with $j<p$
would miss the diameter from $A_p$ into the $B$ block;
similarly an edge to $B_j$ with $j>1$ would miss the
diameter from $B_1$. Each facing endpoint is used at most
once per group. If two same-group participants were tight
to the first endpoint of the opposite gap in forward order,
a cut from the earlier participant and the unit from the
later one to that endpoint would be disjoint and noncrossing,
although all six distances on their four sites are at most
one. Reverse for the last endpoint. This proves the bound
four without assuming a matching of cut pairs.

Let $i$ be the number of isolates with **no unit partner
anywhere**, and $j$ the number of nonparticipating doubles.
Outside the $c$ participants, every supported isolate has
one active unit contact plus a second precisely at these
$j$ doubles. Thus
$$
  \mu(1)\le (c-1)+4+(N-L-c-i)+j
         =N+3-L-i+j\le N+1-i .
$$
Richness of one forces $i=0$ and $j=L-2$. Every seam
double is then an actual site, so $m\le t<w$.

Finally apply [2106, Theorem 1, case 1](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md).
The path with isolates is a forest without siblings among
the leaves, $D<5/4$, and the required minimum bound holds.
Its supported class includes the cut participants even
when they have **no** active support; the unsupported class
is exactly the $i$ counted here. Hence $\mu(m)\le N$.
