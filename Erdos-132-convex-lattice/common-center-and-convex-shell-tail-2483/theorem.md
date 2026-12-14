# A common center for heavy circles, with a uniform tail bound for convex subsets

Let $P$ be a finite planar set with at least two sites. Write $D$ for the number of its distinct positive distances. A circle always has positive radius. A set is in strictly convex position if its points are vertices of its own convex hull.

**Theorem.** Mark every circle containing more than $2+(162D^2)^{1/3}$ sites of $P$. All marked circles have the same center $o$. If there are no marks, choose any $o$. This choice depends only on $P$. For **every** subset $Y\subseteq P$ in strictly convex position:

1. Fewer than $100D^{8/9}$ points of $Y$ are outside the union of the marked circles.
2. List the marked circles by decreasing population in $Y$, breaking ties arbitrarily. Write $R_t$ for the number of sites of $Y$ not on the first $t$ of them (use all if fewer are available). For every integer $t\ge1$,
$$
       R_t\le\max\{100D^{8/9},\sqrt{5000/t}\ D\}.                 \tag{1}
$$
In particular at most $\lceil D^{2/9}/2\rceil$ of the marked circles suffice to leave at most $100D^{8/9}$ sites of $Y$ uncovered. A possible point at $o$ is always counted as uncovered.

There is no initial convexity or point-count assumption for the common-center assertion. The bound in (1) also holds for the $t$ fullest **of all** positive-radius shells about $o$ measured in $Y$, which can only improve coverage. We do not assert a single order optimal for different choices of $Y$, or control of all the nonconvex sites by these $t$ circles.

**Context (checked December 14, 2026).** For cross distances on nonconcentric circles the balanced exponent $3/2$ is known. In particular [Natarajan–Sheffer, *Distinct Distances on Pfaffian Curves*, Theorems 1.1–1.2](https://doi.org/10.1007/s00454-026-00872-4) give $\Omega(\min\{a^{3/4}b^{3/4},a^2,b^2\})$, building on [Pach–de Zeeuw](https://arxiv.org/abs/1308.0177) and [Solymosi–Zahl](https://arxiv.org/abs/2211.13294). Below we give an elementary circle calculation with explicit constants, allowing several concentric pin circles. We use the finite convex-subset inequality of [1997, (1)](https://github.com/blakestone-x/math/blob/953d915c7af28e604e50bbea8d394e3c3b8a2669/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/theorem.md) and ideas from [2466, §§1–2](https://github.com/blakestone-x/math/blob/953d915c7af28e604e50bbea8d394e3c3b8a2669/Erdos-132-convex-lattice/convex-subset-inverse-threshold-2466/theorem.md). The latter's Theorem B controls a positive fraction on $O((D/|Y|)^2)$ concentric circles. Our goal here is a **common** center and an explicit estimate for the entire tail, without a priority claim or an unrestricted inverse theorem.

## 1. A cyclic profile calculation using cross distances only

Let $A$ consist of $a\ge4$ distinct points on a circle of center $c$. Let $X$ consist of $b\ge2$ distinct points on $s$ positive-radius circles of center $o\ne c$; take just the occupied radii. Allow $A\cap X\ne\varnothing$. Write $L$ for the number of different **positive** distances between $A$ and $X$. Put $e=a-2$. We will show
$$
       \frac{e^3 b^2}{27L^2}
           \le 4 e^2s^2+2eb+4(s-1)b.                            \tag{2}
$$

Use the directed edges joining cyclically consecutive points of $A$, including the wrap edge. At most two edge lines pass through $o$: for an exterior point the directions to the polygon form a closed interval of width less than $\pi$ by strict separation, and a supporting line through that point must give an end direction. For a boundary point use the one or two incident edges, and for an interior point none is possible. Distinct sides have distinct lines. Keep any $e$ edges whose lines avoid $o$; the **same** edges are kept for every pin in $X$. With origin $o$, the two endpoint vectors of each retained edge are linearly independent.

Give distance zero rank $0$; give the $L$ positive cross distances ranks $1,\ldots,L$ in increasing order. For a fixed $x\in X$ the sum of absolute rank differences on the full cycle is at most $2L$. Indeed if $x=c$ it is zero. Otherwise distance on the circle increases on the semicircle from the nearest to the farthest point and decreases on the return. For precision, extend the rank function monotonically by counting positive cross distances at most the given argument. Insert the two extrema in the cyclic list if absent. The refined variation is twice the rank range and deleting the inserted terms cannot increase it. Our retained edges merely drop nonnegative summands; there is no reconnection across discarded edges. Also some $x\ne c$ exists, and each one of the $L+1$ possible levels from this pin meets the anchor circle at most twice. Thus $a\le 2(L+1)$ and $e\le 2L$.

For each retained edge $(U_i,V_i)$ and each pin $x$, form the ordered pair of ranks of $|U_i-x|,|V_i-x|$. Let $E$ count ordered equal-profile pairs $(i,x),(j,y)$ including identical occurrences. Put $T=6L/e$ and weight a profile $(p,q)$ by $w(p,q)=(1-|p-q|/T)_+$. Its total weight over occurrences is at least $eb-2Lb/T=2eb/3$. Over distinct profiles the sum of squared weights is at most
$$
 (L+1)\left(1+2\int_0^T(1-u/T)^2\,du\right)
       =(L+1)(1+4L/e)\le12L^2/e.
$$
Here the decreasing integrand bounds the sum over positive integer gaps, with both signs allowed. Since $E$ is the sum of squared multiplicities, Cauchy–Schwarz gives $E\ge e^3b^2/(27L^2)$.

## 2. Equal and exchanged radii

Fix $i,j$ and the shell radii $|x|=r$, $|y|=t$, still in coordinates centered at $o$. Equality of the two squared distances gives
$$
 U_j\cdot y= U_i\cdot x+
        (|U_j|^2+t^2-|U_i|^2-r^2)/2
$$
and the same equation with $V$ in place of $U$. The rank-two property gives $y=Kx+u$ for an invertible real matrix $K$. On $|x|=r$, the equation $|Kx+u|^2=t^2$ has at most four solutions unless identically satisfied: substituting $x=r(\cos\theta,\sin\theta)$ and multiplying the resulting trigonometric polynomial by $\exp(2\mathrm i\theta)$ gives a polynomial of degree at most four in $\exp(\mathrm i\theta)$. Each solution gives at most one $y$, hence the ordinary contribution is at most $4e^2s^2$.

In an identity, the first harmonics give $K^\top u=0$, so $u=0$, and the second harmonics force $K^\top K$ scalar. The constant term then gives $K=qR$ for $q=t/r$ and an orthogonal $R$, reflections included. Thus
$$
      U_i=qR^\top U_j,\qquad |U_i|^2-|U_j|^2=t^2-r^2
$$
and similarly at the other endpoint. Every circle centered at $o$ meets the anchor circle in at most two points since $c\ne o$. The $U_i$ are distinct as $i$ varies.

* For $t=r$, given $i,x$ there are at most two choices of $j$ by $|U_j|=|U_i|$. The radius $t$ is fixed by $x$ and $y$ is then unique if it exists. This costs at most $2eb$ in all.
* For $t\ne r$, subtraction gives $(q^2-1)|U_j|^2=(q^2-1)r^2$. Hence $|U_j|=r$, $|U_i|=t$. For each $x$ and each of the other $s-1$ choices of $t$, there are at most two choices of each of $i,j$, and again at most one $y$. This costs at most $4(s-1)b$.

This proves (2), allowing coincidences between pin and anchor sites throughout.

For **two nonconcentric circles** choose the smaller population $a$ as anchors and $b\ge a$ as pins, $s=1$. The right side of (2) is at most $6eb$, so
$$
              (a-2)^2 b\le 162L^2.                              \tag{3}
$$
For two marked circles in $P$ one has $L\le D$, while $(a-2)^2 b>(a-2)^3>162D^2$. Therefore any two marked circles are concentric. The marked family is finite since three noncollinear sites determine a circle.

## 3. Removing shells in decreasing population order

For any strictly convex subset $Z\subseteq P$ with $R=|Z|\ge 100D^{8/9}$ let $H_Z$ be its largest circle population. Apply the finite inequality of [1997, (1)](https://github.com/blakestone-x/math/blob/953d915c7af28e604e50bbea8d394e3c3b8a2669/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/theorem.md) to $Z$ **alone**, with $m=\lfloor R/10\rfloor$ and its own number of distances bounded by $D$. Because $R\ge100$, $R/11\le m\le R/10$. Consequently
$$
 \frac73H_Z\ge \frac{4m^3}{9D^2}-16m^{3/4}
    \ge \frac{R^3}{3000D^2}-3R^{3/4}
    \ge \left(\frac1{3000}-\frac1{10000}\right)\frac{R^3}{D^2}.
$$
Indeed $4\cdot3000>9\cdot11^3$, $16^4<3^4\,10^3$, and $R^{9/4}\ge100^{9/4}D^2>30000D^2$. Thus
$$
             H_Z\ge R^3/(10000D^2)\ge100D^{2/3}
                   >2+(162D^2)^{1/3}.                         \tag{4}
$$
A maximizing circle is marked in $P$. Taking $Z$ to be the sites of $Y$ outside all marks shows that this residual has size strictly below the threshold, proving part 1.

Now let $R_0=|Y|$. As long as $R_j\ge100D^{8/9}$, the residual sites form a strictly convex subset, hence by (4) the next marked shell removes at least $R_j^3/(10000D^2)$ sites. This greedy choice coincides with decreasing original population in $Y$, since distinct marked circles are disjoint. If $R_{j+1}>0$, use $(1-u)^{-2}\ge1+2u$ for $0\le u<1$, with $u=R_j^2/(10000D^2)$ (strictly less than one by the positive remainder), to obtain
$$
                  R_{j+1}^{-2}\ge R_j^{-2}+1/(5000D^2).
$$
If the process drops below the threshold it stays there. Otherwise summation proves (1). The stated choice of $t$ follows by substitution.

**Reproduction.** Run `python3 -IB verify.py` and compare with [replay.txt](replay.txt). This is an exact integer/rational diagnostic, not an enumeration needed by the proof. It includes shared sites, a pin at the anchor center, full two-edge deletion, a reflected swap, an ordinary four-intersection example and the threshold constants.
