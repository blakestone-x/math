# Linear incidence bounds in a fixed number of outer layers

Let $A$ consist of $n$ planar points and have at most $K\ge1$ rare positive distances (multiplicity at most $n$ among unordered pairs). Let $1\le I\le J$ be integers, and suppose the top $J$ positive distance values $\Lambda$ exist and each is at least half the diameter. Write $F$ for the graph of their pairs. Write $B_i$ for the first $i$ convex layers, peeling **only extreme vertices**, so sites interior to hull edges are not peeled with those edges.

Call a subgraph $G\subseteq F$ protected if, for each edge $xy$ of $G$, each endpoint has another neighbor in $F$ at distance at least $|x-y|$. The other edges need not be in $G$. This condition holds for the union of the separate distance 2-cores. It also holds after deleting **at most $n$ edges in total** from $F$: mark one longest incident edge at every nonisolated vertex and discard the union of the marks. Every surviving edge has the required witnesses among the original marked edges.

**Theorem.** Put
$$
R=2^{11}J^9,\qquad \Delta=2J^2,\qquad
W=(J-1)\Delta+ I(2J-1).
$$
If $q\ge1$ and $n\ge\max(128K,\,2^{168}q^{18}R^6)$, then every protected subgraph satisfies
$$
e(G[B_I])\le (3+I)|B_I|+6IWn/q+576 I J^3. \tag{L}
$$
The term $576 I J^3$ pays only for boundary vertices. More precisely, remove from $G$ all vertices that are boundary in the first $J$ layers as defined below, obtaining $G^\circ$. Then $G^\circ$ has maximum degree at most $\Delta$, at most $576J^4$ edges were lost, and
$$
e(G^\circ[B_I])\le(3+I)|B_I|+6IWn/q. \tag{L'}
$$
Thus for fixed $I$, a sufficiently large set with few rare distances supports only linearly many protected long edges there, with leading coefficient independent of $J$ when the error terms are small.

## 1. Direction bins and a protected degree bound

We use the opposite-bin construction of [batch 1215, §2](../effective-opposite-bins-1215/theorem.md), on each of the first $J$ layers. At every extreme vertex choose a strictly inward supporting normal and put it in the nearest of 36 equal angular bins, assigning ties once. A bin in one layer is an arc. In the positively oriented frame with vertical axis the bin center, sort by increasing horizontal coordinate. Each arc in its own frame has secant slopes of absolute value at most $\tan(\pi/36)<1/10$ and is strictly convex upwards. Declare its first and last $J$ sites boundary, counting each at most once. By the proof in batch 1215, any long edge with both ends interior joins exactly opposite bins. Moreover, its direction from one end is within $\pi/36$ of the inward bin center there. Entire arc pairs with such an edge satisfy Mehta's separation condition. These facts apply to any number of layers: that proof uses the two endpoint arcs separately, not the number of layers.

Every edge of $F$ lies in $B_J$ by [Mehta's layer lemma](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Layers.lean#L142-L144). Boundary vertices number at most $72J$ per layer.

Fix a site and a length $d$ which is $j$-th largest. In any sector of angle $\pi/2$, there are at most $4j-2$ protected neighbors at length $d$. To see this, place the site at the origin, and a median neighbor in angular order at $z=(d,0)$. Choose another neighbor $w=(a,b)\ne0$ of $z$ with $|w-z|\ge d$ by protection. Thus $|w|^2\ge2da$. Take the side of the median opposite the sign of $b$, either side if $b=0$. For every other neighbor $z'=d(\cos\theta,\sin\theta)$ on that side we have $w\cdot z'< da$ if $a>0$, and $w\cdot z'\le0$ otherwise. In either case $|w-z'|>d$. Each of the $j-1$ larger lengths accounts for at most two such sites by intersecting circles with distinct centers $0,w$. Therefore $\lfloor(t-1)/2\rfloor\le2(j-1)$ for a sector count $t$, giving $t\le4j-2$.

Summing over $j$ and four sectors gives maximum degree $8J^2$ in $G$. After deleting boundary vertices all directions at one site fit in a single sector, so the degree is at most $\sum_{j=1}^J(4j-2)=\Delta$. This proves the stated boundary costs.

## 2. Cutting an arc at pinned lengths

Use the list $\mathcal R$ from [the rigid-triples lemma](triples.md), of size at most $R$. In each arc of the first $I$ layers, split the full arc order greedily into maximal consecutive segments with no pair at a length in $\mathcal R$. More explicitly, start a segment and close it just before the first site that would create such a pair with an earlier site in this segment. The offending site starts the next segment. For every cut, record an interval from one such earlier site to the offending site. The intervals have disjoint interiors in index space.

Let $C$ be the total number of cuts. We have
$$
C\le 6I n/q. \tag{3}
$$
Indeed group each layer's 36 bins into six runs of six consecutive bins. Each run forms one chain of width $\pi/3$, in which the individual arc orders concatenate. In the common tangent frame its inward normals are within $\pi/6$ of the vertical, so every secant has slope of absolute value at most $\tan(\pi/6)$. For two sites ordered by the common horizontal coordinate, their two strictly supporting slopes lie strictly below and above the secant slope respectively. Hence the normals occur in angular order, and each bin is consecutive; the horizontal order within it agrees with the local frame since the axes differ by at most $5\pi/36$ and forward chords are within $\pi/6$ of the common horizontal. This remains true at bin ties. All the recorded intervals in a run therefore have disjoint interiors in the run's chain order. The [ordered-interval corollary](variable.md) with $b=1$ gives (3).

## 3. Only a bounded number of repeated visits per cut

Count ordered edges of $G^\circ[B_I]$ from each original arc $X$ separately. In this count only, skip as sources the first $2J-2$ sites of every noninitial segment of $X$ (skip it all if shorter). The total skipped ordered edges are at most $(2J-2)\Delta C$. Two retained sites lying on opposite sides of a cut have positions in the original arc differing by at least $2J-1$.

For a segment let $X_s$ be its retained interior sources, and let $Y_s$ be the set of sites reached by these sources along the counted edges. All triangles of $X_s$ are strictly obtuse: at the middle vertex the two vectors have opposite horizontal signs and slopes of absolute value less than $1/10$. No triple has three common neighbors in $Y_s$ even in the full graph $F$, as that would pin a length inside the segment by [the rigid-triples lemma](triples.md). Thus the [order-three bound (T)](triples.md), applied to all long incidences of $X_s\times Y_s$, charges at most $6|X_s|+2|Y_s|$ ordered edges.

For each source arc $X$, a reached site $y$ lies in one of at most $I$ opposite arcs. Over all source arcs, first visits of $y$ cost at most $I$ occurrences in the sum of the $|Y_s|$, one possible opposite source arc per layer. For repeated visits by the same source arc, charge each after the first to a distinct cut spanned by visits to $y$, e.g. the cut just before the newly visited segment.

Fix one cut and one opposite arc $Y$. At most $2J-1$ sites of $Y$ can be visited from both sides of this cut. Otherwise the first and last such sites in the full order of $Y$ differ in position by at least $2J-1$. Use an edge from a retained source to the left of the cut to the later site of $Y$, and one from a retained source to the right to the earlier site. These edges violate [Mehta's no-cross lemma, based on Morić and Pritchard](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxPoly.lean#L109-L118): both position differences are at least $2J-1$ in the opposed orders. The separated-arc hypotheses hold by §1 and we used the original orders before skipping any sites.

Consequently
$$
\sum_s |Y_s|\le I|B_I|+ I(2J-1) C,\qquad
\sum_s |X_s|\le |B_I|.
$$
Add the skipped ordered edges and divide by two. The bound is $(3+I)|B_I|+WC$, giving (L') by (3). To count edges of $G[B_I]$ only the boundary vertices of the first $I$ layers need be restored; at most $72IJ\cdot8J^2$ extra edges are incident to them. This proves (L).
