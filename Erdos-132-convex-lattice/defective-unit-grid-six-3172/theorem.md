# One or two extra corners on a bare six-path with two pins (3172)

Use the original bare diameter path, cut and pin notation of [3171](sources.md). The greatest two distances are $D>1$ and $1$ after scaling. Let $n\ge25$ and suppose that the number of pins is exactly two and that the set has fewer than two rare distances. Here a realized distance is rare if it occurs on at most $n$ unordered pairs. Write $b$ for the number of selected pivots, $g$ for the number of components of the nonempty cut graph on its endpoints, and $f$ for the number of active-to-cut unit contacts. Let $A$ be the six path vertices, $C$ all cut endpoints, $B$ all isolates with a unit partner, and $T=A\cup C$. Set
$$
K=\bigcap_{U\in T}\overline{B}(U,1),\qquad
K^\ast=\bigcap_{Y\in B}\overline{B}(Y,1).
$$

**Theorem.** The only possible unsaturated triples $(b,g,f)$ are $(3,1,4),(4,1,3),(4,2,4)$. For each respective triple $K$ has exactly $1,1,2$ nonsmooth boundary points outside $B$; $K^\ast$ has the same number outside $T$. For $K$, any pair attaining its diameter, if greater than one, consists of nonsmooth boundary points and includes at least one of the extra points. The exact corner count is not a bound on the lengths involving those points. They are not original sites in the incidence count.

## Original incidence ledger

The [3136](sources.md) cut ledger is $2+g+e\le b\le4$, where $e$ counts missing switches and outer-arm units. Thus $b$ is either 3 or 4. If $b=3$, $g=1$ and no arm is missing. If $b=4$, the near-displacement formula of [3160](sources.md) implies equal turns at the four pivots. The three bare switches then have equal length by the alternating-vector formula in [3171, §2](sources.md). Since $e\le1$, none is missing, so $e=4-f$. These possibilities give the three triples above, together with the saturated $(4,1,4)$ case already excluded by 3171.

All $T$-sites have a unit partner in $B$. Each cut endpoint has a cut partner. When $b=4$ the seam supports hit all six path vertices; when $b=3$ the intact outer arms hit the four terminal path vertices and the three seams still hit both inner vertices. Each member of $B$ has a unit partner in $T$. Put $E=B\setminus C$, $c=|C|$. By the [1960](sources.md) cut forest and the occupied-jump selection correspondence in [3136](sources.md), the total number of unit incidences in $T\times B$ is
$$
J=2(c-g)+f+|E|+b.
$$
Cuts are incidences in both orders; each $E$-site has one active partner except that the $b$ selections have two. Thus the deficit $h=|T|+|B|-J=6+2g-f-b$ is $1,1,2$, respectively. All cross distances are at most one.

## Missing sides and nonsmooth points

For any $U\in T$, its unit circle meets $K$ in a connected short arc, possibly a point, containing a member of $B$. Indeed each other distinct center's disk clips the circle to an arc shorter than a semicircle or a point. If there are two distinct common points, the minor arc between them lies in every clipped arc; except at its endpoints it lies strictly inside each of the other disks. Each member of $B$ is strictly exposed by a partner disk, so the cyclic polygon order is the boundary order on $K$; this includes the case of simultaneous tight circles. The existing bound $|B|\ge16$ and strict exposure imply noncollinearity, hence interior of $K$.

A circle with $j$ original contacts claims $j-1$ successive $B$-intervals along its trace on $\partial K$. Two circles cannot claim a common interval, since their two intersections would be separated by at least $\sqrt{4-D^2}>1$ (use $D<1.172$ from [3160](sources.md)), larger than the diameter of $B$. Thus exactly $J-|T|=|B|-h$ cyclic intervals are claimed. A claimed interval has no nonsmooth point in its interior. An unclaimed interval has at least one: otherwise its open boundary arc has a single center and the endpoints share that center. If there were two distinct interior nonsmooth points, the positive-length circle arc between consecutive such points would be the entire circle trace, by connectedness and the change of center at both ends. That trace contains no original $B$-contact, a contradiction. Consequently each missing interval contains precisely one extra corner. Distinct centers cannot yield equal outward unit normals at a common point, and external tangency would preclude interior. A multiple junction counts only once irrespective of the number of tight circles.

Exchange $T,B$ to obtain the dual result. The unit-circle intersections now have separation at least $\sqrt3>D$, since the centers are in $B$; strict exposure, noncollinearity and the same unit incidences apply.

## Above-unit diameter

Suppose $x,y\in K$ attain its diameter and $|x-y|>1$. At a smooth endpoint $x$, stationarity on its supporting unit circle makes $x,y$, and its center $U$ collinear. As $y$ is also in that disk, the strict inequality forces $U$ to lie strictly between $x$ and $y$. This is impossible for $U\in A$, since its diameter partner in $A\subset T$ excludes $U$ from $K$, and for $U\in C$, since its cut partner in $T$ strictly exposes $U$ in $K$. Interior endpoints cannot maximize positive distance either. Both endpoints are therefore corners. Two original points of $B$ cannot realize a distance above one, proving the localization. No bound or rarity is asserted for the unsaturated case itself.
