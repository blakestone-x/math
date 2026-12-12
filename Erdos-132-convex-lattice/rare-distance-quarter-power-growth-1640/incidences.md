# Incidence inputs: translated arcs, heavy shells and inverse frames

We give the estimates needed in [the prefix proof](theorem.md) with all incidence exponents shown. Here $A$ has $n$ distinct planar points and at most $n/128$ rare distances, so at most $n/2+n/128+1\le n$ distance values including zero. The only external inputs to the shell comparison are the circle estimate in batch 1596 and the cited algebraic-curve theorem.

## 1. Crossing bounds

For $a$ points and $b$ distinct curves, each of the following families has
$$
O\big((ab)^{2/3}+a+b\big)
\tag{I1}
$$
incidences: straight lines; circles of a fixed positive radius; translates of the graph on an interval of a differentiable function whose derivative is strictly monotone. In each case two different curves meet in at most two points and two distinct points belong to at most two curves. For translates of the graph, a difference $f(x+h)-f(x)$ is strictly monotone where defined for fixed $h\ne0$. This proves both properties and also distinguishes different translating vectors.

For completeness, join consecutive incident points along each curve, using a single ordered path even on a circle. The resulting number of edges is at least the incidence count minus $b$ and edge multiplicity is at most two. Keep one edge per pair. The resulting simple graph on $a$ vertices has crossing number $O(b^2)$: distinct curves meet at most twice, and no edge has a vertex in its interior. Multiple crossings at one nonvertex can be resolved inside a small disk with at most one crossing per pair of entering arcs. At vertices one can separate incident arcs radially.

Recall the elementary crossing argument. In a crossing-minimal drawing with intersections in general position, adjacent edges need not cross: at a crossing of adjacent edges swap their initial portions from the common endpoint and smooth the crossing, removing any loops. A graph on $a$ vertices with $e$ edges and $c$ crossings satisfies $c\ge e-3a$ by deleting edges to make it planar. If $e\ge6a>0$, keeping vertices independently with probability $p=6a/e$ and applying this inequality in expectation gives $p^4 c\ge p^2 e-3pa$, so $c\gg e^3/a^2$. This proves (I1). In particular $r$ distinct lines have at most
$$
O(r^2/t^3+r/t)
\tag{I2}
$$
points on at least $t$ lines for integers $t\ge2$: absorb the point-count term of (I1) for large $t$, and use line pairs for bounded $t$.

## 2. The total mass of heavy circles

There is an absolute constant $C$ such that the union of all circles containing more than $C n^{3/4}$ sites contains only $O(n^{11/12})$ sites.

First, any two different such circles are concentric. Otherwise [Pach and de Zeeuw, *Distinct distances on algebraic curves in the plane*, Theorem 1.2](https://arxiv.org/pdf/1308.0177#page=2) ([journal version](https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/abs/distinct-distances-on-algebraic-curves-in-the-plane/0C7AC997A40A263E521284A61804CE46)) applied to these two irreducible quadratic curves gives at least a constant times $\min((ab)^{2/3},a^2,b^2)$ distances between $a,b$ sites respectively. Discarding at most two intersection sites if needed, this exceeds $n$ for large enough $C$. Moreover every circle contains at most $2^{16}n^{5/6}$ sites by [batch 1596, §2](../effective-normalized-frames-and-ring-energy-1596/theorem.md) with $Q=n^{1/6}/2^{16}$ and $K=\lfloor n/128\rfloor$, for sufficiently large $n$.

Assume there are heavy circles and use their common center. Write $a_i$ for the occupancies on the selected radii $r_i$, put $h=\sum_i a_i$, $k$ for the number of radii, and $T_0=C n^{3/4}$. The number of ordered equal-distance comparisons among all ordered pairs of these $h$ sites, including zero, is at least $h^4/n$ by Cauchy–Schwarz.

For an ordered quadruple of radii $a,b,c,d$ compare lengths between the first two and between the last two. When the unordered radius multisets coincide, the total over all such choices is $O(n^{5/6}h^2)$. Indeed for the shell indices $i,j$ of the first pair, choose its two points, then a point on the smaller second shell and at most two on the other by circle intersection. All listed radii are positive, so the pin is not the common center. Allow both orders and sum $O(a_i a_j\min(a_i,a_j))$.

For unmatched radii, write the four angular coordinates as $x,y,z,t\in[0,2\pi)$. The comparison is
$$
\cos(z-t)=\alpha\cos(x-y)+\beta,\qquad
\alpha=ab/(cd)>0,\quad \beta=(c^2+d^2-a^2-b^2)/(2cd).
$$
We do not have $(\alpha,\beta)=(1,0)$, since equal products and sums of squares give equal unordered pairs of positive radii. On the bounded domain $|u|,|v|<2\pi$, the curve $\cos v=\alpha\cos u+\beta$ splits into boundedly many graphs of the type in (I1) and boundedly many individual points. Indeed off $\sin v=0$ use branches of the inverse cosine; there
$$
v''=\alpha\,
\frac{-\alpha\beta\cos^2u+(1-\alpha^2-\beta^2)\cos u-\alpha\beta}{\sin^3 v}.
$$
The numerator is not identically zero by the excluded case. Roots and endpoints split the branches as claimed. This is the same convex-angle mechanism as in [Mehta's circle argument](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/CircleAuxCommon.lean), used here to count all four angular variables directly.

For shell indices $i,j,l,s$, apply (I1) to the $a_i a_l$ points $(x,z)$ and $a_j a_s$ translates by $(y,t)$ of each branch. Individual exceptional points cost at most $a_j a_s$ each. Summing over all unmatched choices costs
$$
O\left(\left(\sum_i a_i^{2/3}\right)^4+k^2h^2\right)
=O\left(h^4/T_0^{4/3}+h^4/T_0^2\right).
$$
Taking $C$ sufficiently large makes this at most $h^4/(2n)$. Comparison with the matched term gives $h^2\ll n^{11/6}$, proving the assertion.

## 3. A bound on small inverse-frame classes

Consider $r$ direct isometries $h_j$ of the plane with distinct preimages of zero. For each point $w$ group them by $v=h_j^{-1}w$, with class sizes $a_{w,v}$. Call a class small if its size is at most $2\sqrt r$, and put
$$
E_w^s=\sum_{v:\,\mathrm{small}} a_{w,v}(a_{w,v}-1).
$$
We claim that
$$
\sum_w (E_w^s)^{3/2}\ll r^{5/2}.
\tag{I3}
$$

In complex coordinates the graph of each inverse frame is a line $v=\beta_j w+\gamma_j$, with $|\beta_j|=1$. The lines are distinct. We detail how to use the real bound (I2) here. Rotate the $v$-coordinate by one common phase to avoid slope $-1$. Then change coordinates to $s=v+w$, $t=-\mathrm i(v-w)$, where $\mathrm i^2=-1$. The new slopes $-\mathrm i(\beta_j-1)/(\beta_j+1)$ are real. Apply the **same** generic real-linear functional $\mathbb C\to\mathbb R$ to both coordinates $s,t$. The lines remain lines with their given real slopes. We can preserve distinct parallel intercepts and distinct images of every pair of distinct intersection points, avoiding finitely many forbidden directions. There are only finitely many points of multiplicity at least two before projection. All their incidences persist, and any additional projected incidences only enlarge the upper bound.

Thus (I2) bounds the number of classes of size at least $t$. By Cauchy–Schwarz or the power mean inequality applied with weights $a_{w,v}$,
$$
(E_w^s)^{3/2}\le\sqrt r
\sum_{v:\,2\le a_{w,v}\le2\sqrt r}a_{w,v}^{5/2}.
$$
For dyadic $2\le t\le2\sqrt r$ the sum of the latter powers across all classes of sizes in $[t,2t)$ is $O(r^2 t^{-1/2}+r t^{3/2})$. The dyadic sum is $O(r^2)$, proving (I3).
