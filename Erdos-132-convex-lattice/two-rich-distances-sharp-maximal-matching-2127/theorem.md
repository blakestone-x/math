# Sharp minimum size of a maximal matching for two rich distances

For planar $n$-site sets and two distinct positive lengths each occurring on more than $n$ unordered pairs, consider the union graph of those distance classes. A matching is **maximal** if no further edge can be added, not necessarily if it has greatest cardinality. Minimize the size of a maximal matching over all such sets, choices of lengths and maximal matchings.

**Theorem.** This minimum is
$$
                           (1/4+o(1))\sqrt n .
$$
Examples attaining the leading constant exist for every sufficiently large $n$. This complements the sharp $1/2$ for the minimum possible **maximum** matching size in [2125](../two-rich-distance-union-matching-2125/theorem.md).

For the lower bound the endpoints of every maximal matching are a vertex cover, so the vertex-cover bound of 2125 applies. We construct the upper bound; the point is to pair the pins by disjoint edges while avoiding all edges between satellites.

## 1. Six caps

Take $t=\lfloor\sqrt n/4\rfloor$, $T=2t$, $d=1/(100t)$ and $\epsilon=d^3$. Use lengths $1,1+\epsilon$. Start with horizontal pins
$$
                  A_i=(id,0),\quad B_i=(1+id,0),\qquad 1\le i\le t.
$$
We will keep $A_i$ fixed and move $B_i$ very slightly on the unit circle about $A_i$. In particular all $t$ bars $A_iB_i$ remain edges.

For every unordered pin pair, take both circle intersections under each of the four independent assignments of the two lengths as radii. Call the resulting sites satellites. Initially all pin distances lie in $[d,1.01]$, so every pair of assigned circles intersects transversely twice. If a satellite $(x,y)$ belongs to two pins of abscissas $z_i,z_j$, subtraction gives
$$
                     |2x-z_i-z_j|\le (2\epsilon+\epsilon^2)/d<3d^2.
$$
A third pin of abscissa $z_k$ would change the squared range relative to the first by
$$
         |z_k-z_i|\,|z_k+z_i-2x|\ge d(d-3d^2)>2\epsilon+\epsilon^2,
$$
impossible at the two prescribed lengths. This applies also to cross pairs of pins at distance near one. Thus different pairs give disjoint satellite sets. On one pair the assignments are determined by the two distances, and the two intersections have opposite signs of $y$. All satellites are distinct and disjoint from the pins.

Use six open caps (disks) of radius $.03$, centered respectively at
$$
    AA:(0,\pm1),\qquad AB:(1/2,\pm\sqrt3/2),\qquad BB:(1,\pm1).
$$
Each satellite belongs to the cap of its defining pin types and its own sign. Indeed its horizontal error from the designated cap center is below $.011$. For same-type pins its horizontal displacement from either pin is below $.006$, giving $.999<|y|<1.001$. For opposite types the displacement from either pin is between $.494$ and $.506$, giving $.86<|y|<.87$. These bounds follow by squaring with radii in $[1,1.000001]$ and imply the strict cap membership.

Pairs inside one cap have length below $.06$. Opposite signs give separation at least $\sqrt3-.06>1+\epsilon$. For one sign, the $AB$ center is at distance $\sqrt{2-\sqrt3}<.53$ from either other center of that sign; these inter-cap pairs have length below $.59$. Thus the only possible satellite edges join an $AA$ and a $BB$ satellite of the same sign.

## 2. Avoiding the exceptional contacts

There exist small relatively open arcs of allowed motion for the $B_i$ about their starting positions on their respective unit circles such that throughout the product of these arcs all intersections persist in their designated caps, distinct from each other and from the distinct pins, with no third pin at a prescribed range. This follows by continuity of the two transverse intersection branches and the finitely many strict inequalities for each fixed $t$. Shrink the arcs to keep every $B_i$ at abscissa greater than $.9$. It is not required that the arc sizes be uniform in $t$.

Choose positions for $B_i$ in order. For each previously fixed $B_j$ and each $AA$ satellite $Z$ (all such satellites are fixed), forbid any contact of a new $BB$ satellite $Y$ for $B_i,B_j$ with $Z$ at either length. For fixed prescribed $|YB_j|$ and $|YZ|$ there are at most two candidate points $Y$: the centers $B_j,Z$ differ in abscissa. Only candidates in the $BB$ caps need consideration, so each such $Y$ differs from $A_i$. For either value of $|YB_i|$ there are then at most two possible positions of $B_i$ by combining that range with $|A_iB_i|=1$. This eliminates only finitely many points of the allowed open arc. Choices at later indices do not affect these $AA$ or already determined $BB$ satellites. The cap bounds exclude all other types of satellite edges independently of this procedure.

At the end, the satellite set is independent and the disjoint bars cover all pins. The resulting matching of size $t$ is therefore maximal on this assembly.

## 3. Counts and padding

There are $8\binom T2$ satellites. Per defining pair each distance gets eight incidences with the pins (four from the equal assignment and two from each mixed assignment). Thus there are $4T^2-3T$ sites and at least $4T(T-1)$ edges at each length, ignoring any pin-pin edges.

Let $j$ be the least positive integer with $j2^{j-1}\ge24T$. Then $2^j<96T/(j-1)=o(T)$ for large $T$. As in 2125, take $j$ unit vectors with distinct subset sums, choosing each vector to avoid the finite differences of old sums. Their $2^j$ sums realize at least $j2^{j-1}$ distinct unordered unit pairs by toggling an index. Add two such panels, one unscaled and one scaled by $1+\epsilon$. Translate the panels far from each other and from the assembly. Since
$$
                4T^2\le n<4(T+2)^2,
$$
there is room for these $2\cdot2^j$ sites in addition to the assembly for every sufficiently large $n$. Fill to exactly $n$ sites by isolated sites. All between-piece distances, including distances to and between these fillers, are taken greater than $1+\epsilon$. Each label now has at least $4T(T-1)+24T>n$ edges for large $T$.

Extend the bars by arbitrary maximal matchings inside the two panels. There is no edge between unmatched vertices of the full graph, and the matching size is at most
$$
                        t+2^j=(1/4+o(1))\sqrt n .
$$
This proves the claimed sharp leading constant. $\square$
