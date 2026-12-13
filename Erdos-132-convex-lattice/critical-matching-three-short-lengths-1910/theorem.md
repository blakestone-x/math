# Packing three short ranks at the critical matching gap

Let a finite planar set of distinct points have diameter $D>1$, second-largest distinct distance one and minimum distance $0<m<1/2$. Assume its entire diameter graph consists of at least three pairwise disjoint edges and isolated vertices. Let $A$ consist of the diameter endpoints, $B$ of the other sites with a unit neighbor, and $H=A\cup B$; put $a=|A|$, $b=|B|$.

**Theorem.** At the exact critical gap
$$
           D=\sqrt{1-m^2/4}+\sqrt3\,m/2,
$$
at most $3(a+b)$ unordered pairs in $H$ have distance at most $2m$.

In particular if $H$ is the entire set and at least three distinct positive distances are at most $2m$, then some such distance occurs on at most $a+b$ pairs. The diameter gives another rare distance. At other gaps the minimum already works in this all-supported setting by the [matching minimum theorem](../matching-diameter-angular-minimum-dichotomy-1871/theorem.md). No pairs incident to sites outside $H$ are counted.

## Scales and polygon order

Put $p=D^2-1$. Add the vectors of two diameter edges oriented at angle $\theta\le\pi/2$ and regroup into the two cross vectors. Both have length at most one, so $D\cos(\theta/2)\le1$. Among three unoriented lines two make angle at most $\pi/3$. Therefore
$$
 D\le2/\sqrt3,\qquad p=\sqrt3 Dm-m^2,\qquad
 m\le m_*:=1-\sqrt{2/3}<0.184,\qquad
 D\ge 1+0.84m,\qquad p\ge\sqrt3 m.
 \tag{1}
$$
Indeed the defining function $D(m)$ increases up to $m=1/2$ and equals $2/\sqrt3$ at $m_*$. For the linear estimate use
$1-\sqrt{1-m^2/4}=m^2/(4(1+\sqrt{1-m^2/4}))<0.024m$ in this range.

Both $A$ and $B$ are in strictly convex position individually. For $i\in A$ with mate $t_i$, the normal $u_i=(i-t_i)/D$ strictly exposes $i$ in $A$ by its diameter disk. For $z\in B$ choose a unit neighbor $w_z$; the normal $v_z=z-w_z$ strictly exposes $z$ in $B$ since all of $B$ is in that unit disk. For either polygon the chosen normals occur in cyclic vertex order. The shorter angular interval between two such normals contains the intervening side normals on the corresponding chain. Hence its side vectors, and all consecutive nonempty sums of those vectors, point into a sector of the same width. This follows also by listing outward normals of successive sides, with each chosen exposing normal strictly inside its vertex's normal cone. The normals at mates in $A$ are antipodal, so the mate permutation is the half-period shift.

## Short chords

The number of pairs within $B$ at distance at most $2m$ is at most $2b$. For $b\le5$ this is immediate. Otherwise, for such a pair $z,z'$ we have
$$
     |v_z-v_{z'}|\le D+2m<1.524.
$$
The shorter angular interval has width $\Omega$ with $\cos\Omega> -1/5$. A chain of three or more sides could be split into three nonempty consecutive sums, each of length at least $m$, directed into a sector of width $\Omega$. Their sum would have length greater than $2m$. Indeed one may independently turn each of the three vectors to a sector endpoint without increasing the resultant length, choosing the endpoint farthest in angle from the sum of the other two. The directions of those sums are in the sector since $\Omega<\pi$. In the split case the two resulting groups have lengths $x\ge2m,y\ge m$. The squared resultant is at least $x^2+y^2-2xy/5$, a convex quadratic minimized on this quadrant at $(2m,m)$ by the signs of its two partial derivatives there. Its value is $21m^2/5$. The unsplit case is clear. Thus every short pair spans at most two sides in one direction.

Next, **any pair $i,j\in A$ at separation $g\le4m$ is consecutive.** Such a pair cannot be mates since $4m<1$. Write $G=|t_i-t_j|$ and let $2h<\pi$ be the smaller angle of their two normals. The two cross bounds $|i-t_j|,|j-t_i|\le1$ give, by subtraction from the two squared diameter lengths,
$$
          (j-i)\cdot(t_i-t_j)\ge p,\qquad
          gG\ge p,\qquad 2D\sin h\le g+G\le 4m+1.       \tag{2}
$$
For $m\le0.09$ we get $\sin h\le(1+4m)/(2+1.68m)<0.633$. If the chain between $i,j$ selected by the shorter turn contains at least two sides of lengths $x_i'$, its opposite chain has corresponding lengths $y_i'$ satisfying $x_i' y_i'\ge p$ by the same inequality (2). Projection onto the sector midlines and Cauchy give
$$
       gG\ \ge\ \cos^2 h\left(\sum \sqrt{x_i'y_i'}\right)^2
       \ \ge\ 4(1-0.633^2)p > 4m ,
$$
impossible. For $m\ge0.09$, any two successive diameter normals are separated by at least $2\arccos(1/D)$ by the cross-vector estimate (also when the angle is obtuse). A chain of at least two sides would therefore give
$$
     h\ge 2\arccos(1/D),\qquad 1+4m\ge 2D\sin h\ge 4\sqrt p/D .
$$
But $(1+4m)^2<12\sqrt3\,m\le16p/D^2$ on $[0.09,0.184]$ by convexity and the endpoints. This proves the assertion. In particular no site in $B$ has more than two $A$-neighbors at distance at most $2m$: any two would have to be consecutive on a cycle of size at least six.

## Three common neighbors per side

Take any such pair $i,j\in A$, $g\le4m$. Put
$$
  t=g/m,\quad e=(j-i)/g,\quad
  C=\frac{D^2+1-(1+2m)^2}{2D},\quad
  U=\frac{p+g^2}{2Dg}=\frac{\sqrt3}{2t}+\frac{(t-1/t)m}{2D}.
$$
By (2), $p/m\le t\le4$. We show below that
$$
       0.2<C\le 1/2,\quad 0<U\le1/\sqrt3,\qquad
       t+3\left(C\sqrt{1-U^2}+U\sqrt{1-C^2}\right)>4.    \tag{3}
$$

If $z\in B$ lies within $2m$ of both $i$ and $j$, its unit neighbor $w_z$ is neither $i$ nor $j$. The diameter matching implies $|t_i-w_z|,|t_j-w_z|\le1$. Thus $|v_z-Du_i|\le1+2m$, and likewise for $j$. The cross constraints for $i,j$ now yield
$$
       v_z\cdot u_i,\ v_z\cdot u_j\ge C,\qquad
       u_i\cdot e\le-U,\quad u_j\cdot e\ge U.
$$
Every unit vector $v$ satisfying the first two constraints therefore obeys
$$
       |v\cdot e|\le \sqrt{1-C^2}\sqrt{1-U^2}-CU.
$$
Indeed the angle of $v$ from $e$ is at least $\arccos(-U)-\arccos C$ by using $u_i$; use $u_j$ with $-e$ for the other inequality.

For any two distinct common neighbors, their exposing normals have opposite strict dot-product signs against the difference vector. Some positive convex combination is perpendicular to the difference; it is nonzero and after normalization still satisfies the first two constraints since $C>0$. Consequently the absolute projection of their separation onto $e$ is at least
$$
                   m\left(C\sqrt{1-U^2}+U\sqrt{1-C^2}\right).
$$
The projected positions all lie in the intersection of the radius-$2m$ intervals at $i,j$, of length $(4-t)m$. By (3) four positions do not fit. Thus at most **three** sites of $B$ share the two neighbors.

### Numerical inequality without sampling

Regard $D$ as a function of $m$, with $0<D'\le\sqrt3/2$. We have $C=D/2-2m(1+m)/D$. Its derivative satisfies $C'\le D'/2-2$ since
$$
          1+2m-m(1+m)D'/D\ge D
$$
by $D\le1+\sqrt3 m/2$ and $(1+m)D'/D\le1.184\sqrt3/2$. Thus $C\le C(0)=1/2$ and $C\ge C(m_*)>0.2$ by substitution. The expression $U$ is convex in $t$ on $[p/m,4]$ since the coefficient of $1/t$ is positive. Its endpoint values are $D/2$ and $\sqrt3/8+15m/(8D)$, both at most $1/\sqrt3$.

Write $F(C,U)=C\sqrt{1-U^2}+U\sqrt{1-C^2}$. On the preceding rectangle
$$
    0<F_U\le1,\qquad F_C\ge\sqrt{2/3}-1/3>0.48.
$$
For fixed $m$, $U_t\ge-\sqrt3/(2t^2)$, so $t+3F$ increases with $t$ since $t\ge\sqrt3$. It suffices to take $t=p/m=\sqrt3D-m$, $U=D/2$. The resulting expression decreases with $m$: its derivative is bounded above by
$$
      1/2+3\bigl(0.48(\sqrt3/4-2)+\sqrt3/4\bigr)<0.
$$
At $m_*$ the three inputs obey $t>1.816$, $C>0.2$, $U>0.577$. Hence the expression exceeds
$$
         1.816+3(0.2\cdot0.816+0.577\cdot0.979)>4
$$
by monotonicity of $F$ in both arguments, using $\sqrt{1-0.577^2}>0.816$ and $\sqrt{1-0.2^2}>0.979$. This proves (3).

## The opposing-side budget

Charge one mixed pair per site of $B$ with a neighbor within $2m$ in $A$ directly to that site, for at most $b$ pairs. Any second such pair is charged to the side joining the two neighbors, of length at most $4m$. Its charge is at most three by the common-neighbor estimate. Also charge each pair within $A$ of length at most $2m$ to its own side. Group the $a$ sides into $a/2$ opposite pairs. If neither side receives the last type of charge, there are at most six charges in the pair. If one has length at most $2m$, the opposite has length greater than $4m$ by $gG\ge p>8m^2$, and the charge is at most four. Thus at most $3a$ pairs remain beyond the $b$ direct charges and the at most $2b$ pairs inside $B$. This proves the theorem.

## The exact two-rank obstruction

For clarity, let $H$ be the entire set. If the minimum is rich and the theorem does not already supply another rare distance, then **the only distances at most $2m$ are $m$ and $\sqrt{2+\sqrt3}\,m$**. Indeed part 4 of the [matching minimum theorem](../matching-diameter-angular-minimum-dichotomy-1871/theorem.md) supplies an equilateral triangle $ayz$ of side $m$, $a\in A$, and a distinct $x\in B$ with $xy=m$, $xa,xz>m$. Both $xa,xz$ are at most $2m$, so must coincide. The ray $yx$ then bisects the directions $ya,yz$ externally in the sense of pointing opposite their internal bisector, since the internal direction would put $x$ within $m$ of $a$. This gives the displayed value. In particular every pair of consecutive $m$-sides in the polygon of $B$ makes an exterior turn of exactly $30^\circ$: their end chord cannot have length $m$ since minimum pairs in $B$ are sides by the same reference, and $b\ge a+1$ follows by counting at most $b$ minimum sides and at most $b$ mixed minimum pairs by the [critical support theorem](../matching-diameter-critical-threshold-1894/theorem.md), with no minimum pair in $A$.

This reduction does not assert that the two-rank obstruction can occur in a counterexample. The argument does not cover the inactive pairs or claim novelty, external peer review or formal verification.
