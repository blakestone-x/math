# Two short ranks for supported matchings with at least four diameters

Let $n$ distinct planar sites have second-largest distinct distance one and diameter $D>1$. Assume their diameter graph consists of at least four pairwise disjoint edges and isolated vertices. Let $A$ be the diameter endpoints and $B$ the remaining sites. Suppose **every site of $B$ has a unit neighbor**, not necessarily in $A$. Put $a=|A|$, $b=|B|$. Call a distance rare if it occurs on at most $n$ unordered pairs.

**Theorem.** At least one of the two shortest distinct distances is rare. In particular there is a rare distance besides the diameter.

There is no regularity or common-midpoint assumption. The result does not cover three diameter edges, diameter edges with shared endpoints, or sites having neither a unit nor a diameter neighbor.

## 1. The remaining regime

Write $m$ for the minimum. The two sets $A,B$ are each in strictly convex position, exposed respectively by disks about diameter and unit partners. For $i\in A$ write $t_i$ for its mate, $u_i=(i-t_i)/D$ for its exposing normal. For $z\in B$ take any unit neighbor $w_z$ and use $v_z=z-w_z$. These normals expose the corresponding vertices in their **own** polygons; we do not assume that all sites are strict hull vertices.

The $A$-normals occur in vertex order, with mates antipodal. Write $\theta$ for the positive normal turn across any one side. Each turn is below $\pi$ and the turns on a half-period of $a/2$ consecutive sides add to $\pi$. Adding the diameter vectors across a side and regrouping into the two cross vectors of lengths at most one gives $D\cos(\theta/2)\le1$. Thus
$$
             D\le\sec(\pi/a)\le\sec(\pi/8),\qquad
             p:=D^2-1\le 3-2\sqrt2<0.172 .
$$
In particular $am\le\pi D<4$ by the convex perimeter bound (integrate the widths), so $m<1/2$.

Assume the minimum is not rare. By the [matching minimum dichotomy](../matching-diameter-angular-minimum-dichotomy-1871/theorem.md), the critical identity is necessary and there is a second-shortest distance $d$ with
$$
  D=\sqrt{1-m^2/4}+\sqrt3\,m/2,\qquad
  1<q:=d/m\le r:=\sqrt{2+\sqrt3}=2\cos(\pi/12).
$$
In fact that theorem supplies a distance strictly above $m$ and at most $rm$. It also proves that no minimum pair lies within $A$, that minimum pairs in $B$ are sides for $b\ge3$, and that each site of $A$ has at most two minimum neighbors. By the [critical support theorem](../matching-diameter-critical-threshold-1894/theorem.md), each mixed minimum pair $ix$ with $i\in A$, $x\in B$ satisfies $|xt_i|=1$, and distinct mixed minimum pairs use distinct sites of $B$. Since there are at most $b$ minimum pairs within $B$, we have at least $a+1$ mixed minimum pairs, in particular $b\ge a+1$. The bound of two at each endpoint forces some diameter to have a minimum neighbor in $B$ at **each** end. Consequently
$$
                        \operatorname{diam}(B)\ge D-2m.        \tag{1}
$$

We use the following exact ingredients of the [three-short-length theorem](../critical-matching-three-short-lengths-1910/theorem.md), not an assumption that only two distances lie below $2m$:

* $p=\sqrt3 Dm-m^2\ge\sqrt3 m$, $D\ge1+0.84m$, hence here $m<0.1$.
* Each pair in $B$ of length at most $2m$ has a connecting polygonal chain of at most two sides, all directed into a sector of width $\Omega$ with $\cos\Omega>-1/5$ (the shorter turn of the two exposing normals).
* Every pair in $A$ at distance at most $4m$ is consecutive. In particular any site of $B$ has at most two neighbors at distance at most $2m$ in $A$.
* For a side $ij$ of length $g$ the opposite side $t_it_j$ has length $G$ satisfying $gG\ge p$.

Throughout call a pair **short** when it has length $m$ or $d$, equivalently at most $d$. In particular $d<2m<1$.

## 2. Two budgets

Inside $B$ there are at most $b+T$ short pairs, where $T$ counts short chords skipping one vertex, using the chain above. Any such chord has length $d$ and the two sides it spans both have length $m$. Indeed, if one has length $l\ge d$ and the other $s\ge m$, then the chord squares to at least $l^2+s^2-2ls/5>d^2$: the convex quadratic is minimized on this quadrant at $(d,m)$ since $d<2m$. Thus every counted skip consumes at its own middle vertex an exterior turn
$$
              \beta=2\arccos(q/2)\ge\pi/6 .
$$
The middle vertex is unique since $b\ge9$. In fact
$$
                          T\beta<2\pi,\qquad T\le11 .          \tag{2}
$$
For equality every vertex would be counted and $B$ would be a regular $T$-gon of side $m$ with $T\le12$, hence of diameter at most $m/\sin(\pi/12)<4m$, contradicting (1).

Charge one mixed short pair per site of $B$ with at least one short neighbor in $A$ directly to that site. For a side $ij$ of $A$ let $L$ count the common short neighbors in $B$ of its two ends. Each second mixed pair at a site is charged to that side. Also every short active pair is a side of length $d$. Thus the total number of short pairs is at most
$$
       2b+T+W,\qquad
       W=\sum_{\text{sides of }A}\bigl(L+\mathbf 1_{g=d}\bigr).      \tag{3}
$$
A side of positive weight has $g\le2d$. At most one of each pair of opposite sides has positive weight, since $4d^2\le4r^2m^2<p$ by $m<0.1$. The normal turns of all positive-weight sides consequently sum to at most $\pi$.

We will prove $T+W\le17$. Then (3) is at most $2b+17\le 2n+1$ since $a\ge8$, so $m,d$ cannot both be nonrare.

## 3. A side with multiple common neighbors

Fix a positive-weight side $ij$ with normal turn $\theta$ and put $\tau=g/m$. The cross inequalities give
$$
 \frac{\sqrt3}{2\tau}\ \le\ \frac{p+g^2}{2Dg}
 \ \le\ \sin(\theta/2)
 \ \le\ \frac{1+g}{2D}<0.64 .                              \tag{4}
$$
For the first inequality use $\tau\ge1$ and the formula for $p$. For the second, if $e=(j-i)/g$, then $u_j\cdot e\ge(p+g^2)/(2Dg)$ and $u_i\cdot e\le-(p+g^2)/(2Dg)$, and $|u_j-u_i|=2\sin(\theta/2)$. The upper bound uses $G\le1$, $D\ge1+0.84m$ and $g\le 2rm<3.864m$.

Orient $ij$ horizontally with $i$ left of $j$, the active polygon below. The inward rays to $t_i,t_j$ lean toward each other by positive angles $\alpha,\alpha'$ from the downward normal, with $\alpha+\alpha'=\theta$. Indeed the cross bounds give the horizontal signs and both mates are strictly below the side. A common neighbor at distance $s$ from one end makes angle at most $\arccos((p+s^2)/(2Ds))$ there with the ray toward the mate. Consequently, if that neighbor is on or above the side line, the inward tilt of that endpoint must be at least the elevation of the neighbor above the chord (from that endpoint) plus
$$
              \arcsin\frac{p+s^2}{2Ds}\ \ge\
              \arcsin\frac{\sqrt3\,m}{2s}.
$$
Here the elevation is the unsigned angle above the ray toward the other endpoint, so may exceed a right angle. A ray pointing horizontally away from the side cannot satisfy the mate constraint; more generally admissibility requires the angular distance to the inward ray to be acute.

Write $\chi=\arcsin(\sqrt3/(2r))$. If one of the two distances is $m$, a neighbor on or above would require $\theta\ge\pi/3+\chi>2(\chi+\pi/12)$ since $\chi<\pi/6$. This is impossible because
$$
  \sin(\chi+\pi/12)=\sqrt3/4+\sqrt{1-3/(4r^2)}/(2r)>0.64.
$$
For equal distances $d,d$ on or above the line let $\gamma=\arccos(g/(2d))$ be the common elevation. If there is a second common neighbor also of type $d,d$, their separation is $2d\sin\gamma\ge m$ and $\gamma\ge\pi/12$. If instead the other neighbor has an $m$-leg then $g\le m+d$. For $q\le5/4$ even zero elevation contradicts (4), since each tilt is at least $\arcsin(\sqrt3/(2q))$; for $q>5/4$ we have $\cos\gamma\le(1+q)/(2q)<0.9$, again $\gamma>\pi/12$. In all remaining cases $\theta\ge2(\chi+\pi/12)$, impossible.

Therefore if $L\ge2$ all common neighbors are strictly in the same inward half of the intersection of the radius-$d$ disks at $i,j$. Since $g\ge d$ any two such neighbors have distance strictly below $d$. To see this put the endpoints at $(\pm g/2,0)$ and measure positive height inward. For two such points $(v,y),(w,z)$ with $y\ge z>0$, we have $|w|<d-g/2\le g/2$ and
$$
       (v-w)^2+(y-z)^2 < (|v|+g/2)^2+y^2\le d^2.
$$
Thus all their pairwise distances are $m$. Three are impossible because the minimum graph in $B$ is contained in a cycle of length $b\ge9$. This proves $L\le2$. For $L=2$ at least one leg must be $m$, since two distinct intersections of the equal circles lie on opposite sides. Hence $g\le m+d$ in that case.

## 4. When many skips occur

Assume $T\ge8$. By (2), $\pi/6\le\beta<\pi/4$, so $q=2\cos(\beta/2)$. We prove the sharper rule
$$
     L=2\ \Longrightarrow\
     g>d,\quad
     \text{either }\theta>\pi/3
     \text{ or }\ \theta=2\pi/3-2\beta,\quad g=(1+\!2\cos\beta)m
     \text{ in the latter case}.                              \tag{5}
$$

Place the two common neighbors at $x=(0,0)$ and $y=(m,0)$, now independently of the orientation in §3. Because each can have at most one mixed minimum neighbor, the possible distance patterns are limited.

If one active point is at distance $m$ from both, the other is at distance $d$ from both. Their heights on the perpendicular bisector have absolute values $\sqrt3 m/2$ and $\sqrt{q^2-1/4}\,m$. On the same side their separation is at most $m$ since $\sqrt{r^2-1/4}=1+\sqrt3/2$. On opposite sides the second point would lie between the first and its mate: the mate is on the opposite side by both unit contacts and $D> (1+\sqrt3)m$. Both cases are impossible.

Otherwise interchange $i,j$ and $x,y$ as needed so that $|ix|=m$, $|iy|=d$. Reflecting if necessary, write
$$
          i=m(-\cos\beta,\sin\beta).
$$
The normal $u_i$ has angle either $5\pi/6-\beta$ or $7\pi/6-\beta$ from the positive horizontal, since $t_i x$ is unit and the inward ray to $t_i$ makes angle $\pi/6$ with $ix$. The second choice is impossible. Indeed $y-t_i=y-i+D u_i$ would have horizontal coordinate less than $-0.77$ and vertical coordinate of absolute value below $0.29$, using $m<0.1$, $D<1.084$ and $11\pi/12<7\pi/6-\beta\le\pi$. The exposing unit normal $v_y$ has positive horizontal coordinate by strict exposure against $x$. But $w_y\ne i$ as $|iy|=d<1$, so $|w_y-t_i|\le1$, implying
$$
          2v_y\cdot(y-t_i)\ge |y-t_i|^2,
$$
inconsistent with $2(0.29)<0.77^2$.

If $j$ has distances $d,d$ to $x,y$, then $j=m(1/2,\pm\sqrt{q^2-1/4})$. For the plus sign $j-i$ makes angle between $\pi/6$ and $\pi/2$ with the positive horizontal: its vertical component divided by $m$ exceeds $1.77-0.708$ and its horizontal component is below $1.367$. Since $u_i$ has angle in $(7\pi/12,2\pi/3]$, this gives $(j-i)\cdot u_i>0$, impossible. For the minus sign the angle of $j-i$ is between $-5\pi/12$ and $-\pi/4$ (the ratio of absolute vertical to horizontal components is between $1$ and $3$). Thus $g>d$ from the vertical component alone, and $u_i$ makes angle greater than $5\pi/6$ with $j-i$. The tilt at $i$ from §3 is consequently greater than $\pi/3$.

The only remaining case is $|jx|=d$, $|jy|=m$. By the same argument in the reflected frame, if $j$ lies below $xy$ its normal is opposite $u_i$, forcing $j=t_i$, impossible since $g\le 2d<D$. If it lies above, then $j=m(1+\cos\beta,\sin\beta)$ and its normal has angle $\pi/6+\beta$. This gives $\theta=2\pi/3-2\beta$ and $g=(1+2\cos\beta)m>d$. This proves (5).

## 5. The half-period sum

Use $w=L+\mathbf 1_{g=d}$ for a side's weight. For any positive weight, (4) gives:

* $\theta>\pi/7$ since $\tau\le2r$;
* $\theta>2\pi/7$ when $g=d$, since $\tau=q\le r$;
* $\theta>2\pi/11$ when $L=2$, since then $\tau\le1+r$.

Thus always $\theta>w\pi/11$, even for $w=3$ because $2/7>3/11$. It follows that $W\le10$ and $T+W\le17$ if $T\le7$.

If $T\ge8$, (5) ensures that weights are at most two. A weight two from $g=d$ already has $\theta>2\pi/7$. For the weight two alternative in (5) with $\theta=2\pi/3-2\beta$, we use (2) and $\tau=1+2\cos\beta\le1+\sqrt3$. In particular (4) gives $\theta>\pi/5$. This yields the following table, with the indicated strict lower bounds also valid per unit of weight for all other sides:

| $T$ | Bound used for a weight two side of the last type | $\theta/w$ greater than | Maximum $W$ |
|---|---|---|---|
| 8 | $\theta>\pi/5$ | $\pi/10$ | 9 |
| 9 | $\beta<2\pi/9$, so $\theta>2\pi/9$ | $\pi/9$ | 8 |
| 10 | $\beta<\pi/5$, so $\theta>4\pi/15$ | $\pi/8$ | 7 |
| 11 | $\beta<2\pi/11$, so $\theta>10\pi/33$ | $\pi/7$ | 6 |

The last column uses only the sum at most $\pi$ of the positive-weight turns. For the elementary comparisons with (4), one can use $\sin(\pi/14)<0.223$, $\sin(\pi/7)<0.435$, $\sin(\pi/11)<0.283$ and $\sin(\pi/10)<0.310$, each from the degree-five sine upper bound and $\pi<22/7$. In every row $T+W\le17$, as required.

## Scope and checks

The proof uses [the critical three-rank estimate's geometric lemmas](../critical-matching-three-short-lengths-1910/theorem.md) but not its final two-length alternative. In particular other distances in $(d,2m]$ are permitted. The conclusion at a rich minimum is that the **actual second-shortest** distance is rare. The assumptions exclude arbitrary unsupported points. Run `python3 -B verify.py` and compare with [replay.txt](replay.txt) for exact numerical and finite-budget diagnostics. No priority, external review or formal verification claim.
