# One eccentricity budget for the individual distance matchings

Let $S$ be a set of $n\ge2$ distinct points in the Euclidean plane. Order its positive distances $d_1>d_2>\cdots$. At length $d_i$, let $\mu_i$ be the number of unordered pairs, $\nu_i$ the maximum matching size in **that one graph**, and $J_i$ the sites of eccentricity exactly $d_i$ (maximum distance to any site). Put $a=|J_1|$.

**Theorem.** At every realized rank,
$$
                  \mu_i\le 3(i-1)\nu_i+|J_i|.                         \tag{1}
$$
Consequently, writing $x_+=\max(x,0)$,
$$
                  \sum_{i\ge2}(\mu_i-3(i-1)\nu_i)_+\le n-a.           \tag{2}
$$
The summation is over realized ranks. The factor $3$ in (1) is sharp: on a regular hexagon, the second graph consists of two disjoint triangles, with $\mu_2=6$, $\nu_2=2$, $|J_2|=0$.

A rank is rich if $\mu_i>n$. Every rich rank satisfies $3(i-1)\nu_i\ge a+1$. More strongly, at most one rich rank can have
$$
                  \nu_i<\frac{n+a+2}{6(i-1)} .                        \tag{3}
$$
Indeed for every integer $t\ge1$, at most $t-1$ rich ranks can have $3(i-1)\nu_i<n+1-(n-a)/t$, by (2). Thus it is the individual color classes that must support large matchings, with a single shared allowance for exceptions; the matchings need not be disjoint across colors. These are necessary conditions, not an unrestricted two-rare-distances proof.

## 1. Incidences leaving a barrier

The diameter case of (1) is the planar diameter bound applied to its $a$ endpoints. For example each ordered diameter pair gives the unique extremal projections in its direction and on a neighborhood of that direction. The two extremal vertices together change at most $2a$ times as the direction goes around the circle. The collinear case is immediate.

Fix $i\ge2$, $d=d_i$, $g=i-1$. A $d$-target is either high (eccentricity greater than $d$) or low (in $J_i$). By [the sharp pinned bound](../sharp-pinned-rank-degree-1912/theorem.md), any pin sees at most $3g$ high targets at $d$ unless the entire set is a regular $(3g+1)$-gon of radius $d$ with its center, for even $g$. In that exception the polygon order is odd, hence not divisible by six. No polygon chord has length $d$, so the $d$-graph is just the $3g+1$ spokes and (1) holds with equality.

In other cases let $X\subseteq S$, and $L(X)$ be the sites of $J_i$ with a $d$-neighbor in $X$. Then
$$
             \sum_{x\in X}\deg_i(x)\le 3g|X|+|L(X)|.                  \tag{4}
$$
Indeed let $P\subseteq X$ be the pins seeing low targets. Each lies on a supporting line by tangency to a disk containing $S$ centered at such a target. A hull boundary pin sees at most $2g$ high targets, by the supporting-semicircle argument of [the eccentricity bound, §1](../global-distance-rank-eccentricity-bound-1918/theorem.md). There are at most $|P|+|L(X)|$ directed incidences from $P$ to $L(X)$ by the equal-disk argument there in §2: the latter sites lie in all closed radius-$d$ disks centered on the former. The argument applies even with overlap, counting both orders when applicable. Explicitly, if both sets have at least two members, their disk intersection has interior (use a midpoint of two sites in $L(X)$). Each circle contributes one connected boundary arc, a singleton, or nothing. Positive arcs cover the boundary; their transitions cost at most one additional contact per positive arc, singleton constraints at most one apiece. With either set of size at most one the count is immediate. The saving $g|P|\ge |P|$ on high targets pays the first term.

By [Tutte–Berge](https://homepages.cwi.nl/~lex/files/tutteb.pdf) there is an $X$ for which
$$
                 \nu_i=|X|+\sum_C\lfloor |C|/2\rfloor,
$$
where $C$ runs over the components of the $d$-graph off $X$. By (4), to prove (1) it suffices to bound the internal edge count of each component of size $s$ by $3g\lfloor s/2\rfloor$, allowing one extra edge if we exhibit a site of $C$ in $J_i\setminus L(X)$. Such payments are disjoint.

## 2. Components at ranks three and below in length

For $g\ge2$ the stronger internal bound $3g(s-1)/2$ holds. This is immediate for singleton components or a locally diametral $d$ (use the diameter bound). Otherwise the number of locally larger distances is positive and at most $g$. Within the component let $j$ sites have local eccentricity at most $d$, let $c$ count components of their induced $d$-graph including isolates, and let $t$ of the remaining sites have a $d$-neighbor among those $j$. Let $u$ count the union of these $t$ sites with the remaining high sites on the local hull boundary.

By [the eccentricity bound, (2)](../global-distance-rank-eccentricity-bound-1918/theorem.md) the internal count is at most
$$
                \tfrac32 g(s-j)-\tfrac12 gu+t+2j-c.
$$
Using $g$ instead of the local larger-distance count only increases the bound. For $j=1$ subtract one further, since the cross term $t+j$ is then exactly $t$ as a count of edges. When $j=0$, $u\ge3$ (all points count as boundary if collinear), giving the desired saving $3g/2$ from $3gs/2$. When $j=1$, $gu/2\ge t$ and $c=1$, and the extra subtraction suffices. For $j\ge2$ the saving is at least $2(3g/2-2)+1\ge3g/2$.

## 3. A saturated odd component of the second graph

Normalize $d_2=1$. On every component of size $s$ there are at most $\lfloor3s/2\rfloor$ internal unit edges, since unit length is locally at most second in rank; use [Vesztergombi's bound](https://doi.org/10.1016/0012-365X(87)90027-6) or the diameter bound. Only **odd** $s$ attaining $\lfloor3s/2\rfloor=3\lfloor s/2\rfloor+1$ needs payment. Then $s\ge5$, and the local diameter is the global diameter $D>1$. Write $A$ for its endpoints in the component and $B=C\setminus A$. Every site of $A$ is globally active (on a diameter). Every component vertex has an internal unit neighbor by connectivity.

If $|A|=2$ then the unique-diameter count in [§1 here](../unique-diameter-two-rare-distances-1930/theorem.md) gives at most $s+1<\lfloor3s/2\rfloor$ edges. If $B$ is empty the supporting-semicircle bound gives at most $s$. If $|B|=1$ the active-active count is at most $s-1$ by the same bound and the last site adds at most three by the pinned bound. Only $s=5$ could attain saturation, requiring four unit edges among four diameter endpoints. The two remaining pairs must then be disjoint diameters, hence crossing diagonals, with all four sides unit and the diagonals equal. This is a square. No point has unit distance to three corners, since their unique circumcenter has radius $1/\sqrt2$.

We are left with $|A|\ge3$ and $|B|\ge2$. Apply [the jump deficit, (3)](../second-distance-occupancy-defect-1867/theorem.md) **locally** on $C$. As $3s-2\lfloor3s/2\rfloor=1$, its nonnegative integers $u,b,\rho,q,t$ all vanish (each has coefficient at least two). Thus the number of unit edges on $A$ is exactly $|A|$ by the definition of $\rho$. There is no unit edge on $B$: any such pair would be exposed by each other's unit disks and would occupy a simultaneous jump, contradicting $q=0$ by the mark argument of that result. The supporting-semicircle bound now forces exactly two unit neighbors in $A$ at every site of $A$.

Every site in $B$ therefore has an internal unit neighbor in $A$. No site in $B$ can be globally active: it would give that neighbor three globally active unit targets, contrary to the global supporting-semicircle bound. In particular all of $B$ lies in $J_2$. There are also **no global unit edges between two globally inactive sites**. If there were one, restrict to its two endpoints and $A$. The local diameter endpoints would be exactly $A$ and the two inactive sites would occupy a simultaneous jump. The same jump deficit's mark bound $\rho\ge0$ would give at most $|A|-2$ active unit edges, contrary to the $|A|$ already present.

Finally some $Y\in B$ has at least two unit neighbors in $A$; otherwise the component would have at most $|A|+|B|=s$ unit edges. By the [local degree-two lemma](../second-distance-local-degree2-1030/README.md) applied **globally** (there are at least two globally inactive sites), these exhaust its active unit neighbors. The preceding paragraph excludes all other unit neighbors. Thus $Y\in C\cap(J_2\setminus L(X))$, as both neighbors are inside $C$. This pays the extra edge.

Summing over the components proves (1). The sets $J_i$ partition $S$ by eccentricity, yielding (2) and the stated consequences. $\square$
