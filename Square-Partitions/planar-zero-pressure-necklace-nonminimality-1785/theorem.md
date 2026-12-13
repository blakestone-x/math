# Equal-area planar necklaces at zero central pressure are not global minimizers

## 1. Problem and conclusions

We consider the full planar perimeter problem with unit line tension and prescribed areas. Count each interface once, including interfaces with the exterior. Competitors can change topology and a chamber can have more than one component. Equivalently the cost is one half of the sum of the perimeters of all labels including the exterior.

A **necklace** here has precisely the following embedded interface graph. Two disjoint nested simple cycles of $n\ge3$ edges are linked across the annulus by $n$ disjoint spokes matching their vertices in order. There are no other edges. Thus there are $n$ quadrilateral petal faces, a disk face in the center, and the unbounded face. The edges are simple positive-length circular arcs or segments, with angles $120^\circ$ at every vertex. Stationarity means that there are real face pressures and that each oriented edge has counterclockwise turning curvature $p_{\rm left}-p_{\rm right}$. The exterior pressure is zero. There is no a priori restriction on whether a circular edge is major or minor.

Suppose **each petal has the same area $A>0$**, and the central pressure is zero, whether the center represents a distinct chamber of prescribed positive area or a bounded component of the exterior. No rotational symmetry, equality of petal pressures, straightness of spokes or convexity of the polygon of centers is assumed.

Put
$$
 a=\pi/3+\sqrt3/2,\qquad R=\sqrt{A/a},\qquad
 T_n=\frac n4\cot(\pi/n)+\pi-\frac{na}{2}.
$$

**Theorem A (structure).** Necessarily $n\ge7$. Every petal pressure is $1/R$; its inner and outer arcs lie on a common circle of radius $R$, and the spokes are straight. The necklace costs $2naR$. The geometric central area $T$ satisfies
$$
 0<T\le R^2T_n,
$$
with equality in the upper bound only for the regular configuration, up to planar isometry and cyclic choice of indices.

**Theorem B (strict comparison).** For every integer $n\ge7$ and every $0\le t\le T_n$ there is a planar partition of prescribed areas
$$
 \underbrace{a,\ldots,a}_{n\ {\rm times}},\quad t
$$
of cost **less than $2na-1/100$**. Omit the last label when $t=0$. The proof uses regular hexagon patches and either a disk or a circular segment above a row of the patch. The finite comparison is certified by rational bounds. No stationarity of the competitor is required.

It follows by scaling the competitor by $R$ that the necklace can always be beaten by more than $R/100$: use $t=T/R^2$ for a prescribed center, and $t=0$ for an exterior center. If some nonadjacent petals share a prescribed label, merge those labels in the competitor; this cannot increase cost. The conclusion is about the unrestricted **global** minimum. It does not concern local stability, pressure signs in general minimizing clusters, or the connectedness conjecture.

[Proof of A](structure.md) · [Proof of B](comparison.md) · [Exact verifier](check.py) · [Literature and reproduction](sources.md).

## 2. A geometric strengthening for straight spokes

The comparison also excludes the following nonstationary class, without reference to Theorem A. Keep the embedded combinatorics and equal petal areas, require straight spokes, but allow rectifiable curved inner and outer edges and arbitrary meeting angles. For $n\ge7$ and a prescribed central area $T\le R^2T_n$, or for any bounded exterior center, the same strict saving holds.

Indeed take one petal, with straight spokes of lengths $x,y$. Charge it length $w$ equal to the lengths on the inner and outer boundaries plus $(x+y)/2$. In its counterclockwise boundary replace both segments by arcs of angle $2\pi/3$ adding positive signed area. The new length is $w+B(x+y)$, the signed area is $A+C(x^2+y^2)$, where
$$
 B=\frac{2\pi}{3\sqrt3}-\frac12,\qquad C=\frac\pi9-\frac{\sqrt3}{12}>0.
$$
Even if the replacement crosses itself, the signed isoperimetric bound gives
$$
 4\pi A\le (w+B S)^2-2\pi C S^2,\quad S=x+y .
$$
For this bound parametrize by arclength, subtract the mean position, apply Cauchy–Schwarz to the signed area integral and use periodic Wirtinger on each coordinate. The quadratic on the right is concave in $S$, since $\pi-B^2/(2C)=a>0$. Its maximum is $\pi w^2/a$. Thus $w\ge 2\sqrt{aA}$. Summing over all petals gives cost at least $2naR$, and Theorem B applies. This argument alone would not rule out curved spokes in Theorem A.
