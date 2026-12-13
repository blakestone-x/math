# Linear matchings forced by simultaneous richness at fixed distance ranks

For $n$ distinct planar points $S$ write the distinct positive distances in **decreasing** order $d_1>d_2>\cdots$, and let $\mu_i$ count the unordered pairs at $d_i$. Choose any set $I$ of $l\ge2$ ranks, each **rich**, meaning $\mu_i>n$. The diameter is rare, so these ranks are at least two. Put
$$
                 G=\sum_{i\in I}(i-1),\qquad E=\sum_{i\in I}\mu_i ,
$$
and use the simple graph of these $E$ edges.

**Theorem.** Its maximum matching size $\nu$, minimum vertex cover size $\tau$ and the size $p$ of any inclusion-maximal matching satisfy
$$
 \tau\ge\nu\ge \frac{E-n}{3G}\ge\frac{(l-1)n+l}{3G},
 \qquad
 p\ge\frac{E-n}{6G-1}.
$$
In particular simultaneous richness of the second and third lengths forces $\nu\ge(n+2)/9$, and even a greedy maximal matching has size $p\ge(n+2)/17$. No set of fewer than $(n+2)/9$ sites can meet every pair at those two lengths.

This is linear at fixed ranks, in contrast with general two-label square-root matching bounds. It gives a necessary condition on sparse support in a proposed counterexample to the two-rare-distances problem, not a resolution of that problem. We do not claim optimal constants.

## 1. Directed counts from a prescribed set

We use the [pinned bound, 1912](../sharp-pinned-rank-degree-1912/theorem.md), the disk-boundary and forest arguments of [1918](../global-distance-rank-eccentricity-bound-1918/theorem.md), and [Vesztergombi's second-rank inequality](https://doi.org/10.1016/0012-365X(87)90027-6), $\mu_2\le 3n/2$. Recall also the elementary diameter bound $\mu_1\le n$: each ordered diameter gives unique maximum and minimum projections along its direction and hence on an open interval of directions; both extrema together change at most $2n$ times around the convex hull. Collinear sets satisfy the bound directly.

Let $X\subseteq S$ be any set of pins. We claim
$$
           \sum_{x\in X}\deg(x)\le n+3G|X| .                  \tag{1}
$$
In particular edges internal to $X$ count twice. Write $\operatorname{ecc}(Y)=\max_{Z\in S}|YZ|$. At one chosen label $d=d_i$, $g=i-1$, call a target high if its eccentricity exceeds $d$, and low if it equals $d$. These exhaust the $d$-targets. Let $J_i$ be the low sites.

By 1912 at most $3g$ high targets are seen at $d$ from any pin. Indeed the sole possible exception would make the **whole set** a regular $(3g+1)$-gon with its center for even $g$. This odd order is not divisible by six, so the circumradius is not a polygon chord, and neither it nor any chord length is rich.

For the subset $P\subseteq X$ of pins seeing any low target, the bound improves to $2g$: the pin is on the hull boundary, by tangency to a radius-$d$ disk centered on that target and containing $S$. As in 1918 §1, order the high targets in a supporting semicircle from the pin. A median target has a witness farther than $d$ from it. That witness is distinct from the pin and lies in the same semicircle. Distances from the witness increase strictly along at least one inclusive half from the median, by strict increase with absolute angular difference in $[0,\pi]$. This half contains at most $g$ targets. With even size take either middle target, so even the shorter inclusive half has at least half the total.

Directed edges from $P$ to $J_i$ number at most $|P|+|J_i|$. This uses the equal-disk argument of 1918 §2, allowing overlap of the two sets. Indeed $J_i$ is in the intersection of the closed $d$-disks centered at $P$. For at least two sites in $J_i$ the intersection has interior by strict convexity at their midpoint. Each center contributes a connected boundary arc, singleton or nothing, by intersecting its circle with the short arcs imposed by the other disks. Positive arcs cover the boundary, forming a cyclic list; there are at most as many transitions as positive arcs. At a transition two positive arcs meet (the circles are distinct, with disjoint arc interiors). Hence the contacts there and on open arcs total at most $|J_i|$ plus the number of positive arcs; singleton constraints add at most one each. Cases with either set of size at most one are immediate. This counts ordered incidences, including either orientation of an internal edge when applicable.

The rank's contribution is therefore at most
$$
             3g|X|-g|P|+|P|+|J_i|\le3g|X|+|J_i|.
$$
Each vertex has just one eccentricity, so the $J_i$ are disjoint. This proves (1). Taking $X$ a cover gives the cover bound. For endpoints of a maximal matching, (1) counts all edges and counts the $p$ matching edges at least once extra, giving $E+p\le n+6Gp$. 

## 2. The component estimate

For **any** subset of $s$ vertices, the number of chosen edges internal to that subset is at most
$$
                              3G\lfloor s/2\rfloor.            \tag{2}
$$
Here the ranks are global; a chosen length may disappear from the subset, or its rank there may decrease. We explain how to handle even the extra saving for odd $s$. Empty and singleton subsets need no proof.

First fix a chosen rank with $g=i-1\ge2$. We show its contribution is at most $3g(s-1)/2$. This is immediate if absent or locally diametral. Otherwise write $j$ for the number of subset sites whose **local** eccentricity is at most this length, $c$ for the component count of the graph at this length among these $j$ sites (including isolates), $t$ for the number of remaining high sites seeing one of the $j$, and $u$ for the number of high sites that do so or are on the local hull boundary. The profile bound of 1918, equation (2), gives
$$
     \#\text{pairs at this length}
        \le \tfrac32 g(s-j)-\tfrac12g u+t+2j-c .              \tag{3}
$$
The local number of larger distances is at most $g$ and the coefficient of $g$ is nonnegative. For clarity, the high-high degree sum is at most $3g(s-j)-gu$ by the high-pin and supporting semicircle bounds (a high pin cannot be the exceptional regular center). Cross edges number at most $t+j$ by the disk argument. The low-low graph is a forest with $j-c$ edges by 1918 §2, applicable since the local diameter is strictly larger. For $j=1$ the cross count is exactly $t$, so we may subtract one from (3).

The saving relative to $3gs/2$ is sufficient in each case:
* For $j=0$, $u\ge3$, so it is at least $3g/2$. There are at least three sites here; in a collinear subset all sites lie on the boundary.
* For $j=1$, the one-term improvement gives a saving of at least $(3g/2-2)+1+1=3g/2$ since $gu/2\ge t$.
* For $j\ge2$, it is at least $2(3g/2-2)+1\ge3g/2$.

If global rank two is among the choices, it contributes at most $\lfloor3s/2\rfloor$: locally the length is absent, diametral or second. Thus (2) holds for even $s$. For odd $s$ a problem can arise only if rank two contributes **exactly** $\lfloor3s/2\rfloor=3(s-1)/2+1$. Then $s\ge5$ by the simple pair bound, and the length really is locally second. Every vertex is incident locally with a first or second length: deleting a vertex incident with neither would preserve both ranks and violate the second-rank inequality at size $s-1$.

There must also be at least four local hull boundary sites. Otherwise all diameter endpoints, numbering two or three, are among at most three boundary sites. A second-length edge between two nondiameter sites would put **both** on the boundary, by their supporting disks, impossible. The edges between diameter and nondiameter sites at that length number at most $s$ by the disk argument. Within two diameter endpoints there are none, and within three at least two of the three edges are diameters. Thus the local second count would be at most $s+1<\lfloor3s/2\rfloor$.

Now any other chosen label, with $g\ge2$, contributes at most $3g(s-1)/2-1$. Indeed if realized it is below the local second, all vertices are high, and $u\ge4$ in (3) saves at least $2g\ge3g/2+1$. If absent the claim is automatic. Since $l\ge2$, this pays the only possible odd-order extra pair. This proves (2).

## 3. Maximum matching

By the [Tutte–Berge formula](https://homepages.cwi.nl/~lex/files/tutteb.pdf), there is a subset $X$ such that the components $C$ of its complement in the chosen graph satisfy
$$
                  \nu=|X|+\sum_C\lfloor |C|/2\rfloor .
$$
All edges incident with $X$ are counted by (1), and the remainder is bounded by (2) applied separately to the components. Hence
$$
                  E\le n+3G|X|+3G\sum_C\lfloor |C|/2\rfloor
                    = n+3G\nu .
$$
Finally $E\ge l(n+1)$ and $\tau\ge\nu$. This proves the theorem. $\square$
