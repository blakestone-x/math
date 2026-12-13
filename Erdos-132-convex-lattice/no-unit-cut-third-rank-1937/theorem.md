# A linear third-rank bound when every second-rank pair touches a diameter

Let $S$ be $n$ distinct planar sites, with largest distinct distances $D>1$ and one. Write $A$ for the $a\ge3$ sites incident to diameter pairs, and $h$ for the number of diameter pairs. No matching assumption is imposed. Write $F=S\setminus A$ and suppose $|F|\ge2$. The hypothesis of this note is

> **No unit cut:** no two sites of $F$ are at distance one.

Let $B$ be the sites of $F$ having a unit partner, $I=F\setminus B$, $b=|B|$, $i=|I|$, and define
$$
 e=\#\{\text{unit pairs inside }A\},\qquad
 j=\sum_{Y\in B}(\#\{P\in A:|PY|=1\}-1).
$$
For any realized length $r$ let $\mu(r)$ count unordered pairs. The third-largest distinct length $d$ exists because all pairs inside $F$ are strictly shorter than one.

**Theorem.** If $\mu(1)>n$, then $i+1\le j\le a$ and
$$
 \begin{split}
 \mu(d)&\le \min\{a,\tbinom a2-h-e\}+2a+\min\{ai,a+i\}+L,\\
 L&=\begin{cases}2a-j+i& j<a,\\ a&j=a.\end{cases}
 \end{split}
 \tag{1}
$$
In particular $\mu(d)\le 6a-1+i$ and $\mu(d)\le7a-3$.

**Four endpoints.** For $a=4$ the stronger bound $\mu(d)\le19$ holds. Thus the no-unit-cut case with four diameter endpoints satisfies [Erdős–Pach #132](https://www.erdosproblems.com/132) for every $n\ge19$, allowing arbitrary sites unsupported by the two longest lengths. The [separate finite bridge](finite.md) handles orders $5$ through $18$ under its stated classification inputs. Neither the bound (1) nor the four-endpoint deduction assumes that small-order classification.

## 1. Directions, pins and disk contacts

If $X\in A$ and $P$ is any diameter mate, all other site rays from $X$ lie in the same open semicircle about $XP$: indeed
$$
 2(Y-X)\cdot(P-X)\ \ge\ |Y-X|^2>0\qquad(Y\ne X)
$$
by $|PY|\le D$. On a circle centered at $X$, distance to any fixed site $W\ne X$ is strictly smaller at an intermediate ray than the maximum at the two extreme rays. This follows from strict angular comparison within that unwrapped semicircle.

Consider any equal-radius targets from $X$ of radius below $D$ in $A$. An intermediate target would be at distance $D$ from some witness $W$, whereas another target would be farther. Here $W\ne X$ since the radius is below $D$. So at most two such targets occur. In particular $e\le a$ and the number of pairs in $A$ at $d$ is at most $\min(a,\binom a2-h-e)$. Similarly, at any radius **below one** at most two targets from $X$ can belong to $B$: an intermediate one has a unit witness $W\ne X$, and all sites of $B$ are within one of $W$. This last observation in fact works even if unit cuts are allowed. It gives at most $2a$ pairs from $A$ to $B$ at $d$.

We will use the following disk count. For $R>0$, let $K_R$ be the intersection of all closed disks of radius $R$ centered at $A$. For any finite list of distinct points $Y$ in $K_R$, let $k(Y)$ be the number of tight disks, those with $|Y-X|=R$. Then
$$
          \sum_Y\max(0,k(Y)-1)\le a.                        \tag{2}
$$
If there is at most one point this is immediate. Otherwise the midpoint of two distinct points is strictly inside every disk. The outward normals $Y-X$ of the tight disks at a given $Y$ therefore lie in an open semicircle. Their opposites $X-Y$ strictly expose the respective centers in the polygon of $A$: for every other center $Z$,
$$
             2(X-Y)\cdot(Z-X)\le -|Z-X|^2<0 .
$$
Here all $A$ are strict hull vertices, by the diameter disks. On the unit direction circle each interval strictly between consecutive such opposite normals in their common short sector contains an edge normal of the polygon, since the two directions strictly expose different vertices. The intervals are disjoint also for different $Y$: negating any intervening direction gives a nonnegative combination of tight outward normals, strictly exposing $Y$ in $K_R$ by strict convexity of the individual disks. A direction cannot strictly expose two different points. Charging an edge normal in each interval proves (2).

Applying (2) with $R=1$ gives $j\le a$. Since every $Y\in I$ has all its active distances strictly below one, $I\subseteq K_d$, and (2) with $R=d$ bounds the number of pairs from $A$ to $I$ at $d$ by $a+i$, also trivially at most $ai$.

## 2. The extreme sites of each support circle

At a fixed $P\in A$, consider the sites of $B$ on its unit circle, ordered by angle from $P$ in the open semicircle above. Call the first and last sites, when present, its extremes. Any site of $B$ with more than one unit support is extreme at **each** support: if it were intermediate at $P$, measuring distances to another support would force some site of $B$ to exceed distance one from that support. Thus the union of the extreme-site lists has cardinality at most $2a-j$.

If a pair inside $F$ has length $d$, each endpoint in $B$ is extreme at every one of its supports. Otherwise measuring from the other endpoint to the two extremes gives an even longer pair in $F$, impossible since $\operatorname{diam}(F)\le d$. Hence all such pairs occur among at most $2a-j+i$ sites, and they are diameters of that subset. We use the classical planar diameter bound: on $m$ sites there are at most $m$ diameter pairs. For example, their endpoints are strictly convex and disjoint diameters cross by strict diagonal-sum comparison. In the cyclic lift of oriented diameter edges $(u,v)$ with $u<v<u+k$ on the $k$ endpoints, sorted lexicographically over all translates by $(k,k)$, the second coordinate cannot decrease by crossing. Each entry advances at least one coordinate, so there are at most $2k$ entries per period, counting both orientations. The two-endpoint case is immediate. This also shows that the original diameter is rare.

For $j=a$ we can discard the $i$ entirely. Every point of $K_1$ with at least two tight disks is already selected in $B$, since otherwise adjoining that point to the list would violate (2). There are at most $a$ such points. A maximum of distance from any fixed point of $K_1$ over $K_1$ must occur at such a multiple contact. Indeed $K_1$ has interior, and a maximum on an open arc of just one defining circle would have to be in the antipodal direction from its center toward the fixed point. The center itself is outside $K_1$ by its diameter mate; all rays from the center to $K_1$ lie in the open semicircle toward that mate by the same disk calculation as in §1. Thus this antipode is impossible. It follows that the diameter of $K_1$ is realized among the selected multiple contacts, and every diameter endpoint of $K_1$ is one of them. Since $F\subseteq K_1$ contains those contacts, every $d$-pair in $F$ is among them if it exists. Applying the planar diameter bound gives the second line defining $L$.

Adding the four disjoint contributions proves (1). Richness gives
$$
 a+b+i<\mu(1)=e+b+j,\qquad i+1\le j\le a,
$$
using $e\le a$. For $j<a$, (1) gives $\mu(d)\le6a-j+2i\le6a-1+i$, and $i\le a-2$. For $j=a$ we obtain $\mu(d)\le5a+i$, with $i\le a-1$. Both branches give $\mu(d)\le7a-3$.

## 3. The four-endpoint deduction

Here $h\ge2$, $e\le4$ and $e+j\ge5+i$, so $i\le3$. For $i\le1$ use the coarse bound $L\le8-j+i$ to obtain
$$
 \mu(d)\le (4-e)+8+4i+(8-j+i)\le15+4i\le19.
$$
For $i\ge2$ and $e\le3$, necessarily $i=2,e=3,j=4$. Now the improved line of (1) gives
$$
                  \mu(d)\le1+8+6+4=19.
$$

It remains to take $i\ge2,e=4$. Then $h=2$ and $A$ is a unit square: the two diameters have disjoint ends and cross, leaving four unit sides, hence a rhombus with equal diagonals. All four junctions of $K_1$ are at radius $r=(\sqrt3-1)/2$ from the square center on the side-midpoint rays, as follows by intersecting the unit circles at the two ends of each side and taking the point inside the other disks. These are the only multiple contacts: the unit intersections from opposite square corners are the other square corners, outside $K_1$. Also $K_1$ lies in the closed radius-$r$ disk with equality only at the junctions. For a point at radial distance $v$ one of the four square corners, at radius $1/\sqrt2$, deviates from the opposite ray by at most $\pi/4$, giving $v^2+v+1/2\le1$ and the stated equality directions. Since $j\ge3$, at least three junctions are present, including an opposite pair. Hence $d\ge2r$, and the only possible $d$-pairs within $F$ are the two opposite pairs. Thus $\mu(d)\le 0+8+(4+i)+2\le17$. This square calculation is also covered by the [regular even unit-polygon theorem](../regular-even-unit-polygon-third-rare-1892/theorem.md).

This completes the analytic deduction. It concerns the case without unit cuts. It neither excludes all sets with two diameter edges nor resolves the general conjecture. No novelty, formal verification or external refereeing is asserted. Run `python3 -B verify.py` for finite diagnostics and the classification-dependent arithmetic described separately.
