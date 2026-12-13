# A projection bound for wider annular bands

Let $n\ge5$ distinct planar sites determine a least positive length $m$. Fix any $O$, possibly a site, and suppose all sites other than $O$ have radii in $[rm,(r+w)m]$, with $r>2$ and $w\ge0$. A represented distance is **rare** if it occurs on at most $n$ unordered pairs. Write
$$
        \varphi=(1+\sqrt5)/2,\qquad d_0=\sqrt{2+\sqrt3}.
$$

**Theorem.** Suppose
$$
 w<\min\left\{\sin72^\circ-\frac{\varphi^2}{2r},\
                 \cos15^\circ-\frac{d_0^2}{2r}\right\}.           \tag{1}
$$
Then either the shortest or the second-shortest distinct distance is rare, and there are two distinct rare distances altogether.

In particular $w+2/r<\sin72^\circ$ suffices. For every $w<\sin72^\circ$ this gives an explicit finite threshold, with no limit on the number of concentric circles. Two examples, requiring only a bound on the width and not on the inner radius, are

* $w\le .90$ and $n\ge464$;
* $w\le .94$ and $n\ge1871$.

Here width means the greatest minus the least **positive** radius in units of $m$. This is a sufficient condition toward [Erdős #132](https://www.erdosproblems.com/132). It does not assert sharpness of the angular constant. The argument does not need a prohibition on overlapping skipped shortest chords, which was useful in the [narrower band](../wider-annular-band-two-rare-2042/theorem.md).

## 1. One-sided projections

Normalize $m=1$. The diameter is rare: each ordered diameter pair is uniquely extreme along its direction and on a small open interval about it. The maximum and minimum projection vertices change at most $2n$ times in one turn in total, so there are at most $2n$ ordered diameter pairs. Collinear sets are immediate. There are at least two distinct lengths, since a pairwise equidistant planar set has at most three sites. Thus we may suppose the shortest length has more than $n$ pairs.

Let $d>1$ be the second length. We have $d\le d_0$. Indeed some site has at least three unit neighbors. If $d>d_0$, any two directions to three chosen unit neighbors have minor separation $60^\circ$ or greater than $150^\circ$, by the chord formula. Among the three successive directed gaps, none can be $300^\circ$ or more as the other two have size at least $60^\circ$. Two gaps greater than $150^\circ$ are impossible by the sum; two gaps of $60^\circ$ give a forbidden $120^\circ$ separation.

Neither length $1,d$ uses $O$ since $r>2$. The noncentral sites have distinct angular directions about $O$ since $w<1$. Two opposite rays cannot give length $1$ or $d$. Orient each pair of either length in the counterclockwise direction of its minor arc. At each initial site $X$ all its outgoing targets are in the same open half-plane bounded by $OX$.

For a target $Y$, write $x=|OX|$, $y=|OY|$, $L=|XY|\in\{1,d\}$. The component of $Y-X$ along the **outward** radial unit vector at $X$ is
$$
               y-x-\frac{L^2-(y-x)^2}{2x}.
$$
Consequently all such components, including also zero, lie in
$$
                   [r-x-d^2/(2r),\,r+w-x],                  \tag{2}
$$
an interval of length $w+d^2/(2r)$. This uses the one-sided sign of the correction.

We use a simple angle observation. If two such vectors have lengths at least $\ell$ and angular separation at least $\beta\in(0,90^\circ]$, their components together with zero span an interval of length at least $\ell\sin\beta$. Measure their angles in the common half-plane from the outward ray, between $0$ and $180^\circ$. If both components have the same sign, at least one direction differs from $90^\circ$ by at least $\beta$, as required. Otherwise their offsets from $90^\circ$ are $s,t\in[0,90^\circ]$ with $s+t\ge\beta$. The span is at least $\ell(\sin s+\sin t)\ge\ell\sin\beta$: decrease offsets to make their sum $\beta$ and use the addition formula.

## 2. The split at the golden ratio

**If $d\le\varphi$**, any two outgoing targets at a common pin give an angle at least $36^\circ$. Their separation as points is at least one, so their angular cosine is at most
$$
             \frac{L^2+M^2-1}{2LM},\qquad 1\le L,M\le\varphi .
$$
This expression is convex separately in each length, so it is bounded by the largest corner value, $\varphi/2=\cos36^\circ$. Three outgoing targets would therefore give two extreme directions separated by at least $72^\circ$. With $\ell=1$ the angle observation contradicts (1)–(2). Thus the two lengths together have at most two outgoing pairs per noncentral site. Their sum of multiplicities is at most $2n$, so $d$ is rare.

**If $d\ge\varphi$**, consider just the outgoing $d$ targets. Any two have angular separation at least $\beta=2\arcsin(1/(2d))$, where $\beta<90^\circ$. Their components together with zero would span at least
$$
                       d\sin\beta=\sqrt{1-1/(4d^2)} .
$$
But the function
$$
                z\mapsto\sqrt{1-1/(4z^2)}-z^2/(2r)
$$
is concave on $[\varphi,d_0]$, since the square root is increasing and concave and its argument concave. Its minimum is at an endpoint. The radical at $\varphi$ equals $\cos18^\circ=\sin72^\circ$, and at $d_0$ equals $\cos15^\circ$. Thus (1) again contradicts (2). There is at most one outgoing $d$ pair per noncentral site, giving rarity of $d$.

If $d$ is not the diameter we are done. Suppose otherwise; then $O$ is absent. All pairs have angular separation at $O$ at most $2\arcsin(d/(2r))<60^\circ$, by the cosine rule. Unwrapping about one site puts all rays in an interval shorter than $120^\circ$, so the first sees all $n-1\ge4$ others as outgoing targets. In the first case there are at most two. In the second there is at most one outgoing $d$ target, and (2) has length below one. Three unit targets would have extreme directions separated by at least $120^\circ$, giving span at least one by the angle observation with $\beta=90^\circ$. This excludes four outgoing targets in both cases.

## 3. Population examples

Let $r$ now be the actual minimum positive radius. For $r\ge1/2$ the $N\ge n-1$ noncentral open disks of radius $1/2$ are disjoint and lie in an annulus of radii $r-1/2,r+w+1/2$, so
$$
                       N\le4(1+w)(2r+w).
$$
If $r<1/2$ we have $N\le4(1+w)^2$ by outer disk area alone. For $w\le.90$, the upper bound at $r=30$ is $462.84$, so $n\ge464$ forces $r>30$. For $w\le.94$, at $r=120$ it is $1869.6944$, so $n\ge1871$ forces $r>120$. Both assertions now follow from (1) using
$$
       \sin72^\circ>.951,\quad \cos15^\circ>.965,\quad
       \varphi^2<2.619,\quad d_0^2<3.733 ,
$$
which follow by squaring from $\sin^2(72^\circ)=(5+\sqrt5)/8$ and $\cos15^\circ=d_0/2$.
