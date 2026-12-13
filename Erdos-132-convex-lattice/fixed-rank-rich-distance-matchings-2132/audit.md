# Independent internal review: linear matchings at fixed rich ranks

**Verdict: pass.** Reviewed `theorem.md`, SHA-256 `b55dfb3911a33f6fd2213463c7f02091da2450b3b3a9c8e9924beb9c009ae229`. This is an internal mathematical audit of the stated bounds, not formal verification, external peer review, a novelty claim or a proof of the full rare-distance conjecture.

## Inputs

I checked the pinned statement of [1912](../sharp-pinned-rank-degree-1912/theorem.md) and the profile inequality and low-site forest argument of [1918](../global-distance-rank-eccentricity-bound-1918/theorem.md). The pinned exception requires the **entire** set to be a center and a regular polygon of order $3g+1=6q+1$. Its radius is not a chord, and each chord length and the radius occur on just $6q+1$ pairs, fewer than the number of sites. For a local high pin the exception is also impossible independently of richness: the exceptional center has eccentricity equal to the pinned length.

I checked the arbitrary-planar-set version of [Vesztergombi's second-rank bound](https://doi.org/10.1016/0012-365X(87)90027-6) against [Morić and Pritchard, introduction, page 1](https://arxiv.org/pdf/1103.0412) and [Pach, Section 3, page 5](https://math.nyu.edu/~pach/publications/erdosgeombinatorics031313.pdf); the factor is $3/2$, not the convex-position factor $4/3$. I also checked [Tutte–Berge, equation (1)](https://homepages.cwi.nl/~lex/files/tutteb.pdf).

## Directed charges

At each rank, seeing a low target puts the pin on a supporting line because the target's closed disk contains the whole set. All high targets and the median's longer-edge witness are then in the same angular semicircle from the pin. Ordering by angle, the inclusive half going away from the witness yields distinct larger lengths, at least half as many as there are high targets. Thus the improvement from $3g$ to $2g$ is justified even for an even number of targets or collinear sites.

For the directed low incidences the disk intersection contains all low targets. With at least two such targets, their midpoint satisfies every disk constraint strictly. Each contributing circle carries at most one positive arc, since the other equal disks cut out short arcs with connected intersection whenever nonempty. The positive arcs cover the boundary; their interiors are disjoint and the cyclic transitions each add at most one contact. Singleton constraints add at most one contact per center. This remains valid when a center is also a target, since contacts are counted as ordered pairs. The trivial one-site cases require no interior assumption. The $\lvert P\rvert$ term is paid for by the gain $g\lvert P\rvert$ at that rank. The low-target sets are disjoint across ranks, so the additive charge is $n$ **once**, not per rank. Edges internal to the chosen pins are counted twice; the endpoints of a maximal matching therefore give $E+p\le n+6Gp$.

## Components and odd orders

On a subset of size $s$, a realized label has at most its global number $g$ of larger lengths. When not locally diametral, the coefficient of that local number in the profile is $(3(s-j)-u)/2\ge0$, so substituting $g$ is safe. The low graph is a forest because the local diameter is strictly larger than the label. For $g\ge2$ the saving over $3gs/2$ is at least $3g/2$:
* With $j=0$ there are at least three boundary sites, counting all sites in the collinear case.
* With $j=1$ one has $c=1$, the exact cross count $t$ instead of $t+1$, and $gu/2\ge t$.
* With $j\ge2$ the saving is at least $2(3g/2-2)+1=3g-3$.

Absent or locally diametral labels satisfy the desired bound directly for $s\ge2$. For odd $s$ the only possible excess is a single edge from global rank two. Equality at $\lfloor3s/2\rfloor$ requires $s\ge5$ and a genuinely local second rank. Deleting a site incident to neither local top rank would preserve both ranks and contradict the bound at $s-1$. If there were at most three boundary sites, at most three would be diameter endpoints. Any second-length pair between nondiameter sites would supply two more boundary sites by disk tangency, impossible. Cross edges number at most $s$; among the diameter endpoints at most one edge can be second, giving $s+1<\lfloor3s/2\rfloor$. Hence there are at least four boundary sites. For each other realized chosen label all sites are high, so the saving is at least $2g\ge3g/2+1$. An absent further label also saves the needed one. Here the requirement of at least two selected ranks matters.

Finally a minimizing deletion set $X$ in Tutte–Berge gives $\nu=|X|+\sum_C\lfloor|C|/2\rfloor$, with isolated vertices contributing zero. The directed estimate bounds all edges meeting $X$ from above; the rest are internal to the components and take no additional additive charge. This gives $E\le n+3G\nu$. For ranks two and three, $G=3$ and $E-n\ge n+2$, giving denominators $9$ and $17$ as stated.
