# Rare distances on concentric circles, with arbitrary exceptional sites (2698)

For $n\ge2$ distinct sites $P$ in the Euclidean plane, let $D$ be the set of positive distances, counted without repetitions. A distance in $D$ is **rare** if it occurs on at most $n$ unordered pairs of the **whole** set. Let $K$ count these distances.

**Theorem 1.** Suppose $n-s$ of the sites can be covered by $k\ge1$ concentric circles of positive radius. The other $s$ sites are arbitrary, including the possibility of a site at the common center. Then
$$
 K\ \ge\ \frac n2-11s-10000\, k^{4/3} n^{2/3}.                         \tag{1}
$$
In particular, if $s=o(n)$ and $k=o(n^{1/4})$ then $K\ge (1/2-o(1))n$. The leading constant for this class cannot increase, by regular polygons.

**Theorem 2.** If the selected sites consist of $m\ge1$ points on each of $k\ge3$ distinct concentric circles, put $M=km=n-s$. Then
$$
 K\ \ge\ \frac{(k+1)M}{4}-\frac k2-6s-768\,k^{10/3}M^{2/3}.          \tag{2}
$$
For $s=0$ and $3\le k=o(n^{1/7})$ the minimum is $(1+o(1))(k+1)n/4$, including when $k$ grows with $n$.

Neither bound assumes uniform angles or a lower bound on radial separation. The constants in the errors are not optimized. In particular (1) is not the all-orders assertion of Erdős problem 132.

## 1. A translated-angle incidence estimate

Use polar coordinates at the common center and angles in $[0,2\pi)$. For positive radii $a,b,c,d$ with $\{a,b\}\ne\{c,d\}$ as unordered pairs with repetitions, equal distances for angle differences $x,y\in[-2\pi,2\pi]$ have equation
$$
 \cos y=A+B\cos x,\qquad
 A=\frac{c^2+d^2-a^2-b^2}{2cd},\qquad B=\frac{ab}{cd}>0 .             \tag{3}
$$
We have $(A,B)\ne(0,1)$ since the sum of squares and product recover the unordered positive pair.

For the locus (3) in that square, any $L$ distinct translating vectors and $H$ distinct test points give at most
$$
                   128\big(H+L+(HL)^{2/3}\big)                        \tag{4}
$$
incidences, counted by vector and point. We give details of this version of the angular argument of [Mehta and Davis](sources.md).

Divide each coordinate range into four closed monotonicity intervals of cosine. In each of the 16 boxes, (3) is empty, a singleton, or a continuous graph over a nontrivial closed interval of $x$. In the latter case the interior lies off the box edges. There
$$
 y''=\frac{B}{\sin^3 y}\left[(1-A^2-B^2)\cos x-AB(1+\cos^2 x)\right].
$$
The bracket is a nonzero polynomial in $\cos x$, since otherwise $A=0$, $B=1$. There is at most one root in $(-1,1)$: it is linear if $A=0$, and otherwise the product of its two roots is one. Splitting at any interior root gives at most 32 closed strictly convex or strictly concave graph arcs in all, in addition to at most 16 singletons. No differentiability at an arc endpoint is needed.

For a fixed arc, distinct translates intersect at most once. Indeed, for different horizontal shifts the difference of the graph functions is strictly monotone throughout any common interval of positive length, by the strictly monotone derivative in the open interval and continuity at its ends. Equal horizontal shifts give disjoint translates. Join consecutive incident test points on each translate. This draws a simple graph on the $H$ test points with at least $I-L$ edges, where $I$ is the number of incidences for this arc. No edge passes through another test point. Edges intersecting away from shared endpoints have four different endpoints, and there are at most $L^2/2$ such pairs, counting even multiple intersections by pairs.

If the edge count $e>4H$, sample vertices independently with probability $p=4H/e$. Deleting at most one edge per intersecting pair away from shared endpoints leaves a planar graph, so in expectation
$$
 p^2 e\le 3pH+p^4 L^2/2,\qquad e^3\le32H^2L^2.
$$
In all cases $I\le4H+4(HL)^{2/3}+L$. Each singleton costs at most $L$. Summing proves (4), allowing overcounts at the boundaries.

## 2. Collisions between different radial types

Fix the selected $M=n-s$ sites. For $M=0$, (1) is immediate. Drop unused circles and repeated radii so the number of distinct occupied circles, still denoted by $k$, is at most $M$. Write $m_i$ for their populations. For each type $T=(i,j)$, $i\le j$, let $r_T(t)$ be the number of unordered selected pairs of distance $t$ with those two circle indices. We have
$$
 r_{ii}(t)\le m_i,\qquad r_{ij}(t)\le2\min(m_i,m_j)\quad(i<j),         \tag{5}
$$
because the distance circle at any selected pin intersects a positive-radius shell in at most two points; the pin is not the common center. A same-shell edge is counted at both endpoints in the degree bound.

Put $R(t)=\sum_T r_T(t)$ and
$$
 E(t)=\sum_T r_T(t)(R(t)-r_T(t)),\qquad E=\sum_{t\in D}E(t).
$$
Thus types in the energy are **ordered and distinct**. In particular we never estimate a squared multiplicity of just one mixed type by (4).

For $T=(i,j)\ne T'=(p,q)$ write the angle differences in (3) as $x=\beta-\alpha$, $y=\delta-\gamma$ where the four angles lie on circles $i,j,p,q$ respectively. The translating vectors $(\alpha,\gamma)$ have cardinality $m_i m_p$ and the test grid $(\beta,\delta)$ has cardinality $m_jm_q$. Each ordered pair of distance-matched pairs contributes an incidence: fix an orientation on same-shell edges, and otherwise order by shell index. The vector and grid point determine both pairs. Repeated shell indices or a shared endpoint pose no problem. Therefore
$$
 \sum_t r_T(t)r_{T'}(t)
 \ \le\ 128\left[m_i m_p+m_j m_q+(m_i m_j m_p m_q)^{2/3}\right].
$$
Sum over the ordered distinct types and enlarge the sum on the right to all four indices independently. By concavity, $\sum_i m_i^{2/3}\le k^{1/3}M^{2/3}$. Thus
$$
 E\le128\big[2k^2 M^2+(\textstyle\sum_i m_i^{2/3})^4\big]
   \le384\,k^{4/3}M^{8/3},                                         \tag{6}
$$
where the last step uses $k\le M$. All ties, including ties of diameters with other types, are included.

## 3. Charging global multiplicity and proving (2)

Write $\rho(t)$ for the number of unordered pairs at $t$ involving at least one unselected site. Thus $\sum_t \rho(t)\le sn$, but we place no bound on how many different distances involve any one unselected site.

Choose nonnegative weights $w_T\le w$ with $w_T r_T(t)\le1$ for every $T,t$. Put $W(t)=\sum_T w_T r_T(t)$. We use
$$
                           W(t)\le1+\tfrac12 w^2 E(t).                \tag{7}
$$
Indeed $\sum x_i-\sum_{i<j}x_i x_j\le1$ on the unit cube: the left side is affine in each variable separately and at a vertex with $r$ ones is $r-\binom r2\le1$. Apply this with $x_T=w_T r_T(t)$.

Suppose that for some $0<\gamma<1/2$, every type of positive weight has $r_T(t)\le(1-2\gamma)n$. A nonrare distance has $R(t)+\rho(t)>n$.

* If it has $\rho(t)\ge\gamma n$, pay for the $1$ in (7) by $\rho(t)/(\gamma n)$.
* Otherwise $R(t)>(1-\gamma)n$ and $R(t)-r_T(t)>\gamma n$ for every type of positive weight. Thus $W(t)\le wE(t)/(\gamma n)$, even if most pairs belong to a type of weight zero.

Together with (7) at rare distances, this gives
$$
 \sum_t W(t)\ \le\ K+\frac{s}{\gamma}
                   +\max\left\{\frac{w^2}{2},\frac{w}{\gamma n}\right\}E.
                                                                    \tag{8}
$$

For (2) give each diagonal type weight $1/m$ and each mixed type $1/(2m)$. The hypothesis holds with $\gamma=1/6$ since $2m\le2n/3$. By (5) these weights are valid, and
$$
 \sum_t W(t)=\frac{k}{m}\binom m2+\frac{\binom k2}{2m}m^2
              =\frac{(k+1)M}{4}-\frac k2 .
$$
In (8) the coefficient of $E$ is at most $2/m^2$ because $n\ge3m$. Use (6) to prove (2).

For sharpness when $s=0$, put aligned regular $m$-gons on the $k$ circles, taking $m\ge3$. There are at most $\lfloor m/2\rfloor$ within-circle distances per circle and $\lfloor m/2\rfloor+1$ distances between any two circles, by angular offsets. Hence even $|D|$ is at most $(k+1)n/4+\binom k2$. The relative error in (2) tends to zero for $k=o(n^{1/7})$, since $k^{10/3}n^{2/3}/(kn)=(k^7/n)^{1/3}$.

## 4. Arbitrary populations with no circle above $4n/5$

Suppose first that every selected population is at most $4n/5$. We take $\gamma=1/10$.

If no two populations are both larger than $2n/5$, give every type weight $1/n$. By (5) every type has multiplicity at most $4n/5$. The total weight over pairs is $\binom{n-s}2/n\ge n/2-s-1/2$.

Otherwise there is exactly one pair of populations $a,b>2n/5$ each. The type connecting those two circles can be saturated: assign it **zero** weight. Give their two diagonal types weights $1/a,1/b$, respectively, and give all remaining types weight $1/n$. The remaining selected sites number $c=n-s-a-b<n/5$, so every positive-weight type has multiplicity at most $4n/5$ by (5), and its individual weighted multiplicity is at most one. Now
$$
 \sum_t W(t)=\frac{a+b-2}{2}+\frac{(a+b)c+\binom c2}{n}
                  \ge \frac{n-s}{2}-1 ,
$$
because $(a+b)/n>4/5$.

In both cases $w=5/(2n)$ suffices. Equations (6) and (8) give
$$
 K\ge n/2-11s-1-9600\,k^{4/3}n^{2/3},
$$
which implies (1).

## 5. A circle above $4n/5$

We prove a bound independent of the selected set when a circle contains more than $4n/5$ sites. Now use **all** sites on each positive-radius shell about its center, and write $a>4n/5$ for the population of this large shell. There is at most one site at the center. Counting all pairs gives
$$
                    K\ge |D|-\frac{n(n-1)}{2(n+1)}>|D|-n/2 .
$$
We may therefore assume $|D|<n$. Also take $n\ge64$, since (1) is trivial below that.

For any pin on a positive-radius shell let $S_p$ consist of the positive distances from $p$ to the large shell. For pins $p,q$ of different positive radii we claim
$$
                        |S_p\cap S_q|\le B_0=1664\,n^{2/3}.           \tag{9}
$$
Let $U\subset[0,2\pi)$ be the angle set of the large shell. Then $|U-U|\le4|D|+1\le5n$, since the cosine of a real difference in $(-2\pi,2\pi)$ determines at most four possibilities, and the zero difference is included. Write the two pin angles as $\theta,\phi$. For each common distance choose one pair $(x,y)=(u-\theta,v-\phi)$ with $u,v\in U$. These points are distinct and lie on (3), with different unordered radius pairs. Translate by all $(\theta-u',\phi-v')$ with $u',v'\in U$. The images lie on the grid $(U-U)^2$. By (4) with $L=a^2$, $H\le25 n^2$, division by $a^2$ bounds the overlap by
$$
 128(1+H/L+H^{2/3}/L^{1/3})
       \le128(41+10 n^{2/3})\le1664\,n^{2/3}.
$$
Here $25(5/4)^2<40$, $[25(5/4)]^{2/3}<10$ and $n^{2/3}\ge16$.

If only one positive radius occurs, the within-shell distances are all rare by (5) except possibly the single distance to the center. One shell pin gives at least $(a-1)/2$ distances; hence $K\ge(n-2)/2-1$. If at least three positive radii occur, use a pin on the large shell and one on each of two other shells. Each off-shell pin gives at least $a/2$ distances. By (9),
$$
 K> |D|-n/2\ \ge\ (3a-1)/2-3B_0-n/2.
$$
This implies (1).

Finally suppose there is exactly one other positive-radius shell, of size $b\ge1$. Let $F$ be the set of nonrare distances, omitting any distances involving the center (at most two). For $t\in F$, the small-shell and mixed types together contribute at most $3b$ by (5), so the large-shell type contributes more than $n-3b\ge a-2b>a/2$. At least this many large-shell pins see $t$, by the degree-two bound. For any fixed small-shell pin $q$, summing (9) over the $a$ large-shell pins gives
$$
                           |F\cap S_q|\le 2B_0 .
$$
The mixed pairs at distances in $F$ therefore number at most $4bB_0$. For every $t\in F$ we need at least $b$ pairs outside the large-shell type since that type contributes at most $a$ and $a+b\le n$. Thus
$$
 b|F|\le4bB_0+\binom b2 .
$$
Taking one pin on each shell gives $|D|\ge a-1/2-B_0$. Consequently
$$
 K\ge |D|-|F|-2\ge a-b/2-2-5B_0>7n/10-2-5B_0,
$$
again enough for (1). This completes the proof.
