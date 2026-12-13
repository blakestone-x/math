# Rare distances on a fixed number of concentric circles: an elementary multiscale bound

Let $P$ be a finite set of $n\ge2$ distinct points in the Euclidean plane. Relative to a point $O$, there are $k\ge1$ occupied positive radii. The center itself may belong to $P$. A **rare** length is a positive distance realized by at least one and at most $n$ unordered pairs of $P$.

For $t\ge0$ let $\rho(t)$ be the number of rare lengths at most $t$, and define the maximum ball population
$$
                 B(t)=\max_{X\in P}|P\cap\overline B(X,t)|,
$$
including the pin $X$. Let $\rho$ be the total number of rare lengths.

**Theorem.** For every $t\ge0$,
$$
 B(t)\ \le\ (1+2\rho(t))\,82^k
              \prod_{j=0}^{k-1}\bigl(1+(2k+2)j\bigr)
        \ \le\ (1+2\rho(t))(82k^2)^k.                       \tag{1}
$$
In particular
$$
                       \rho\ge\frac{n}{3(82k^2)^k}.          \tag{2}
$$
The dependence on $k$ is explicit; the constants are not claimed sharp. For instance, (1) already forces a local rare length if some ball centered at a site contains more than $(82k^2)^k$ sites. Rarity here is always measured in the entire set, not recomputed in the ball.

For [Erdős–Pach #132](https://www.erdosproblems.com/132), linear rarity for a fixed number of circles also follows asymptotically from the [heavy-circle theorem](https://github.com/blakestone-x/math/blob/8873f4e9da38e14a1a6f384c6ec5f41528ee4678/Erdos-132-convex-lattice/heavy-circle-linear-rarity-1978/theorem.md) or from the radius-pair overlap estimate in [Cinna Davis's proof for Fishburn's threshold, §§3–4](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/). The purpose here is a direct local inequality at every scale, without an incidence theorem. We use the equal-target idea of [the three-circle argument](../three-concentric-circles-from-900-2047/theorem.md); no theorem from it is required. The numerical bound is not intended to settle the all-orders question.

## 1. Radial gaps and scales

List the occupied radii in increasing order $r_1<\cdots<r_k$ and put $r_0=0$, whether or not $O$ is present. Think of the successive radii as vertices of a path. Sort its $k$ edge lengths $r_j-r_{j-1}$ as
$$
             0<g_1\le\cdots\le g_k,\qquad
             s_i=\sum_{j=1}^i g_j,\qquad s_0=0.
$$
Break ties arbitrarily while retaining the identity of each edge. At stage $i$ insert the edge of length $g_i$. Let $M_i$ be the number of unordered pairs of *distinct positive* radii becoming connected for the first time at this stage. Each such pair has difference at most $s_i$. In particular
$$
             \sum_i M_i=\binom{k}{2}.                       \tag{3}
$$

Write $b_i=2s_i$ and $a_i=\max(b_{i-1},2g_i/3)$ for $1\le i\le k$, with $b_0=0$. We pass successively through two intervals
$$
                (b_{i-1},a_i],\qquad(a_i,b_i].
$$
The first, the **gap interval**, may be empty. The second has $b_i\le4a_i$, since $b_{i-1}\le a_i$ and $2g_i\le3a_i$. These intervals cover all positive distances because $b_k=2r_k$.

On a gap interval, a distance $d$ satisfies
$$
                      2s_{i-1}<d\le 2g_i/3.
$$
Every occupied radius is either at most $s_{i-1}$ or at least $g_i$: the latter holds if the path from zero still crosses a not-yet-inserted edge. A point of radius at most $s_{i-1}<d/2$ cannot be an endpoint of $d$. Two such points are too close; any larger endpoint would have radius at least $3d/2$ and be too far. Thus both endpoint radii are at least $3d/2$. They are already connected at stage $i-1$, since their radial difference is at most $d<g_i$. Their entire component has width at most $s_{i-1}<d/2$.

## 2. Equal targets yield a short signature

Fix a pin $X$ of radius $p$ and two distinct targets $Y,Z$ at the same distance $d$ in a gap interval, on the same side of the line $OX$. There are no collinear targets on the line, by the radial bounds just proved. Each side permits at most one target of any given radius, so the two target radii $u,v$ differ.

Set $\Delta=|u-v|$ and $z=|Y-Z|$. We claim
$$
                       z\le\frac4{\sqrt7}\Delta<2\Delta.      \tag{4}
$$
Indeed, for a radius $y$ between $u$ and $v$ there is a unique point on the chosen side at distance $d$ from $X$ and radius $y$. This smooth arc on the $d$-circle exists throughout the interval because $|p-y|<d/2$ and $p,y\ge3d/2$. The angle $\beta$ at this point between the segments to $X$ and $O$ satisfies
$$
           \cos\beta=\frac{y-p}{d}+\frac{d^2-(y-p)^2}{2yd}.
$$
It is greater than $-1/2$ and at most $3/4$: writing $w=|y-p|/d<1/2$, the upper bound is $w+(1-w^2)/3$, increasing up to $w=1/2$. Along the circle the derivative of radius with respect to arc length has absolute value $\sin\beta$, by tangent projection. Hence speed per unit radial change is at most $4/\sqrt7$, proving (4).

Call $(\{u,v\},z)$ the signature of these two targets. If $u,v$ became connected at stage $j$, then $j<i$ and $z<2\Delta\le b_j$, even if the two targets are first used many stages later. For any fixed signature and any given positive pin radius, there are at most **two** possible values of $d$. The radii and $z$ fix the target pair relative to $O$ up to orthogonal transformations, including reflection. The pin lies at the intersection of its circle with the perpendicular bisector of $YZ$. This proof works also when $O,Y,Z$ are collinear.

## 3. One-step population inequality

Fix a cutoff $t\ge0$. Write $U(c)=B(\min(c,t))$, $q=\rho(t)$ and $L(c)$ for the number of all distinct positive distances at most $\min(c,t)$. Counting unordered pairs gives
$$
                      L(c)\le q+\frac{U(c)-1}{2},              \tag{5}
$$
because there are at most $n(U(c)-1)/2$ such pairs, and each nonrare length uses more than $n$ of them.

Charge a pool of $M_j L(b_j)$ possible signatures at stage $j$, and put $P_i=\sum_{j\le i}M_j L(b_j)$, $P_0=0$. This is an upper count; no independence between the choices is needed. By (4), every signature used for a distance $d\le t$ in the gap interval of stage $i$ is in the earlier pool $P_{i-1}$, since $z<2\Delta\le 2s_{i-1}<d\le t$.

There are at most $q+2kP_{i-1}$ realized lengths in this truncated gap interval. In fact every nonrare one has a pin of degree at least three and hence two targets on the same side. Use the two possible lengths per signature per pin radius. For any single pin and length one can count one target on each side, plus the excess on either side. If there are $a>0$ targets on a side, the excess $a-1$ is at most $\binom a2$. A signature fixes the two target radii and allows at most two lengths for this pin. At a given length each side gives at most one pair for these radii. Therefore the total excess at this pin over all lengths in the interval is at most $4P_{i-1}$. This applies even to the rare lengths. The center has no such neighbors. We get
$$
                U(a_i)\le U(b_{i-1})+2q+(4k+4)P_{i-1}.       \tag{6}
$$
It is harmless to use this inequality on an empty or fully truncated interval.

On the second interval, elementary doubling gives
$$
                               U(b_i)\le81\,U(a_i).           \tag{7}
$$
For $t\le a_i$ this is immediate. Otherwise take a maximal subset of points in a pin's truncated $b_i$-ball with mutual distances strictly greater than $a_i$. Their open disks of radius $a_i/2$ are disjoint and lie in a disk of radius $b_i+a_i/2$, so there are at most $(1+2b_i/a_i)^2\le81$ of them. Their closed $a_i$-balls cover the original points by maximality, and the centers are themselves sites of the set.

## 4. Iteration

Set $T_i=U(b_i)+2q+(4k+4)P_i$, so $T_0=1+2q$. By (6)–(7), $U(b_i)\le81T_{i-1}$. Consequently
$$
\begin{aligned}
 T_i
 &\le 81T_{i-1}+T_{i-1}
         +(2k+2)M_i\bigl(U(b_i)+2q\bigr)\\
 &\le 82\bigl(1+(2k+2)M_i\bigr)T_{i-1},
\end{aligned}
$$
using (5). At the last stage $B(t)=U(b_k)\le T_k$.

For completeness, the product of these joining factors is at most the one in (1). Any prefix of $\ell\le k-1$ insertions joins at most $\binom{\ell+1}{2}$ pairs of positive radii. Indeed even if zero is counted, a component with $e$ inserted edges joins $\binom{e+1}2$ pairs; summing these is at most $\binom{\ell+1}2$. The sum of the $\ell$ smallest $M_i$ is at most that prefix sum. Since the path includes zero, this estimate alone has one extra slot. To remove it, **delete the edge incident to zero from the insertion list**. Its joining count is zero, and the other joining counts do not change: the removed vertex is a leaf, so no path between positive radii used that edge. There are now $k-1$ insertions, and the same prefix bound applies. The sorted counts for these insertions have prefix sums at most those of $1,2,\ldots,k-1$, with equal total by (3).

Thus for $f(x)=\log(1+(2k+2)x)$, the sum of $f$ on the sorted counts is at most its sum on $1,\ldots,k-1$. Indeed writing the sorted counts $w_j$ in increasing order, use $f(w_j)-f(j)\le f'(j)(w_j-j)$ and sum by parts: the increments $w_j-j$ have nonpositive prefix sums and zero total, while $f'(j)$ is decreasing. Reinserting the zero yields the first inequality in (1), including $k=1$ with empty positive list. The geometric mean of the displayed $k$ factors is at most their arithmetic mean $1+(2k+2)(k-1)/2=k^2$, giving the second.

Take $t=2r_k$ to get $B(t)=n$. The diameter is rare: in its own direction each ordered diametral pair gives unique minimum and maximum projections, hence occurs on an open interval. The two support vertices change in total at most $2n$ times in one turn, proving the bound of $n$ unordered pairs (for collinear points it is immediate). Hence $1+2\rho\le3\rho$, proving (2).

**Reproduction.** Run `python3 -IB verify.py` and compare with `replay.txt`. The checker exercises gap orders, signature accounting and local populations on finite exact data. The proof above is independent of these tests.
