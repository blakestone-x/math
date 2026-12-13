# Two rare distances whenever the diameter is unique

**Theorem.** Let $S$ be a set of $n\ge5$ distinct points in the Euclidean plane. If exactly one pair realizes the diameter, then **another** realized distance occurs on at most $n$ unordered pairs.

There is no support, angular gap or convexity hypothesis. This is a case of [Erdős–Pach #132](https://www.erdosproblems.com/132), not its resolution for sets with several diameters. The restriction $n\ge5$ matters even here: two equilateral triangles glued along one side give the four-point rhombus with five unit pairs and a unique diameter $\sqrt3$; see [Clemen, Dumitrescu and Liu, Conjecture 1.1](https://arxiv.org/html/2505.04283v5).

The proof uses no small-order atlas. Richness of the second rank saturates a crossing count, leaving two arcs of possible interior sites. Richness of the minimum then fixes the step size on both arcs. Except for two short integer cases, a chord from a diameter endpoint to the next step gives the desired distance.

## 1. Saturation

Scale the second-largest distance to one. Write $P=(0,0)$, $Q=(D,0)$ for the diameter endpoints, $D>1$, and $B=S\setminus\{P,Q\}$, $b=|B|=n-2$. Let $N$ be the number of unit pairs. Assume $N>n$, since otherwise we are done.

Call a unit pair in $B$ a **cut** and let $C$ be the set of cut endpoints. A cut crosses every disjoint unit pair and $PQ$ in their relative interiors. Indeed place its endpoints at $(\pm1/2,0)$. Every other site has horizontal coordinate strictly between $-1/2$ and $1/2$ and is in both unit disks. Two such sites $x,y$ with $x_2\ge y_2\ge0$ have
$$
 |x-y|^2<(|x_1|+1/2)^2+x_2^2\le1.
$$
The same applies below the line. Each cut endpoint is strictly exposed in $S$ by tangency to the unit disk centered at the other endpoint; $P,Q$ are strictly exposed by their diameter disks. These are the cut observations of [the regular-even count, §1](../regular-even-separated-minimum-1925/theorem.md).

Without cuts, at most two sites of $B$ can be unit neighbors of both $P,Q$, giving $N\le b+2$. Thus there is a cut. Now no site of $B\setminus C$ can be at unit distance from both $P,Q$: both segments would have to cross any fixed cut, which separates $P,Q$.

In clockwise convex order on $\{P,Q\}\cup C$ write
$$
 P,\ U_1,\ldots,U_s,\ Q,\ V_1,\ldots,V_t
$$
with $U$ above and $V$ below $PQ$; $s,t\ge1$ and $c:=|C|=s+t$. Every cut joins the lists. Its index pairs $(i,j)$ for $U_iV_j$ are ordered coordinatewise because disjoint cuts cross. Thus there are at most $c-1$ cuts. Unit contacts from $C$ to $\{P,Q\}$ are possible only at
$$
 U_1Q,\quad U_sP,\quad V_1P,\quad V_tQ.
 \tag{1}
$$
For example $U_iQ$ for $i>1$ could not cross a cut incident to $U_1$; reversing or interchanging the lists gives the other restrictions. Hence
$$
 b+2<N\le(c-1)+4+(b-c)=b+3.
$$
Equality on the right forces all four contacts (1), every site of $B\setminus C$ to have exactly one unit neighbor, and a path of cut indices from $(1,1)$ to $(s,t)$ increasing one coordinate by one at each step. In particular $U_1V_1$ and $U_sV_t$ are cuts.

## 2. Arc order, endpoint distances and the largest lens

Put $\omega=\arccos(D/2)$, so $0<\omega<\pi/3$ (the existence of a cut gives $D<2$). Write
$$
 X(\alpha)=(\cos\alpha,\sin\alpha),\qquad
 Y(\beta)=(D-\cos\beta,\sin\beta)
$$
for the two unit arcs centered at $P,Q$ respectively, with parameters of absolute value at most $\omega$. The four contacts are
$$
 U_s=X(\alpha_+),\quad V_1=X(-\alpha_-),\qquad
 U_1=Y(\beta_+),\quad V_t=Y(-\beta_-),
$$
where all four unsigned angles are positive. For $0\le u,v\le\omega$ put
$$
 F(u,v)=|X(u)-Y(-v)|^2-1
       =D^2+1-2D(\cos u+\cos v)+2\cos(u-v).
$$
This is strictly increasing in each variable (differentiate, using $D>1$). It vanishes at $(\alpha_+,\beta_-)$ and $(\alpha_-,\beta_+)$. Since $F(\omega,\omega)=4\sin^2\omega-1$, we have $D\le\sqrt3$. Set
$$
 \lambda=\pi/3-\omega,\qquad 0<\lambda\le\pi/6.
$$
As $X(\omega)=Y(\omega)$, one has $F(\omega,\lambda)=F(\lambda,\omega)=0$. Thus all four angles belong to $[\lambda,\omega]$. An angle equal to $\omega$ means the corresponding list is a singleton by (1); conversely a singleton gives both angles on its side equal to $\omega$, and both on the other side equal to $\lambda$.

Every site of $B\setminus C$ belongs either to the open $X$-arc with parameters $(-\alpha_-,\alpha_+)$ or to the open $Y$-arc with parameters $(-\beta_-,\beta_+)$. Indeed it has a unit contact with $P$ or $Q$; extending beyond an indicated endpoint would violate a unit bound by strict increase of $F$ against the opposite cut endpoint. Call these sites **singles**. All sites of $B$ are in strictly convex position as a set: for each site, the unit disk about any unit neighbor contains $B$ and strictly exposes that site by tangency. In the polygon of $B$ the two closed arcs thus give consecutive chains from $U_s$ to $V_1$ and from $V_t$ to $U_1$, respectively, with singles in parameter order. Indeed the radial exposing normals on each arc are in that clockwise interval between the normals at its endpoints, and strictly exposing normals occur in vertex order. The cyclic order on $C$ is inherited from the order in §1. If $s=t=1$ the two chains use opposite intervals between their common endpoints.

For later use put
$$
 G(z)=\sqrt{D^2+1-2D\cos z}\qquad (0\le z\le\omega).
$$
This strictly increasing function gives $|PY(\beta)|=G(|\beta|)$ and $|QX(\alpha)|=G(|\alpha|)$. At each fixed length $0<d<1$, at most **four** pairs from $\{P,Q\}$ to $B$ have length $d$. Moreover, a minimum pair of length below one from $P$ must end on the closed $Y$-arc, and likewise from $Q$ on the closed $X$-arc. To see this, from $P$ the distances to the upper cut endpoints strictly decrease from $U_s$ to $U_1$, and likewise from $V_1$ to $V_t$ below. This follows from the [pinned order theorem](../exposed-targets-pinned-distance-degree-1899/theorem.md) with source $P$, comparison point $Q$ and scale $D$: cut endpoints are visible by their unit witnesses, have distances below $D$, and the rays are acute to $PQ$ and ordered by strict convexity on $\{P,Q\}\cup C$. Continuing on the corresponding half of the $Y$-arc toward zero strictly decreases distance by $G$. A site at parameter zero, if present, is closer than all the others on these lists. The $X$-arc singles are at distance one from $P$. The argument at $Q$ is symmetric.

If $D=\sqrt3$, then $\omega=\lambda=\pi/6$ and both lists are singletons. Since $n\ge5$ there is at least one single. For an $X$-arc single with absolute parameter $u<\omega$, its farthest distance to $B$ is at most $2\sin((\omega+u)/2)$, attained at the opposite corner. On its own arc this follows by the chord formula; on the $Y$-arc the maximum is again at an endpoint, since the ray from $Q$ to the single and all rays on that arc make angles of absolute value less than $\pi/2$ with $QP$, so the largest angular deviation is at an endpoint. Yet
$$
 G(u)^2-4\sin^2((\omega+u)/2)=2-2\cos(\omega-u)>0.
$$
The other arc works identically. Thus the largest distance below one exists and is realized only from $\{P,Q\}$ to singles, at most four times. This proves the result here.

## 3. Minimum edges and the exceptional corner

Suppose henceforth $D<\sqrt3$. At least one of the cut lists has two or more sites. Let $m$ be the minimum distance and $\delta=2\arcsin(m/2)$. Write
$$
 m_*=2\sin(\omega-\pi/6).
$$
We have
$$
 m\le m_*,\qquad m\le\sqrt{(D^2-1)/2},\qquad m<0.7.
 \tag{2}
$$
For the first assertion use the distinct endpoints on a nonsingleton side. For $u,v\in[\lambda,\omega]$ the same-side distance satisfies
$$
 L(u,v)^2:=|X(u)-Y(v)|^2=D^2+2-2D(\cos u+\cos v)+2\cos(u+v).
$$
Its maximum is at a corner of the parameter square: in each variable the derivative of the square has the sign of $(D-\cos v)\tan u-\sin v$ or its counterpart. The corner values of $L$ are zero at $(\omega,\omega)$ and $m_*$ at the other three. For the second assertion take $z=\min(\alpha_+,\beta_-)$, so $D^2+3-4D\cos z=F(z,z)\le0$ and $m\le G(z)$. If $D\le1.4$ this gives $m^2\le0.48$; otherwise $m_*=\sqrt3\sin\omega-\cos\omega<1.733(0.715)-0.7<0.7$.

Every minimum pair inside $B$ is a side of its polygon, with at most one exception described below. First, if at least one endpoint is in $C$, choose its exposing unit normal using a cut partner, and choose any unit partner for the other endpoint. Those partners have separation at most one, so the normals differ by at most $1+m<\sqrt3$. The shorter turn is less than $120^\circ$, forcing a polygon side. In detail, the side normals on that chain are between the two exposing normals, so all the directed sides and their nonempty consecutive sums lie in a sector of width less than $120^\circ$. An intervening vertex would see the minimum pair at angle greater than $60^\circ$, impossible. This also applies to two singles on the same arc by their common unit partner.

For singles on different arcs, each absolute angle is at most $\omega-\delta$ by separation from the respective arc endpoints. Their horizontal separation is therefore at least
$$
 2\cos(\omega-\delta)-D=2m\sin(\omega-\delta/2)\ge m
$$
by $\delta\le2\omega-\pi/3$ from (2). Equality of their distance with $m$ requires $m=m_*$ and both signed angles equal to $\lambda$ or both to $-\lambda$. Both corresponding arc endpoints on that side must be at $\omega$, so that list is a singleton. There can be at most one such pair.

We settle this equality case now. Reflect so the upper list is the singleton. Then the lower endpoints have angles $-\lambda$, and the extra pair consists of $X(\lambda),Y(\lambda)$. Since
$$
 G(\lambda)^2-m_*^2=D^2-2,
$$
we must have $D\ge\sqrt2$. For $D>\sqrt2$ no mixed minimum pair (one endpoint in $\{P,Q\}$ and one in $B$) is possible. Indeed $G(\lambda)>m$ would require a single strictly between $-\lambda$ and $\lambda$ on one arc. This requires $2\lambda\ge2\delta$ by spacing. As $\delta=\pi/3-2\lambda$, it forces $\lambda\ge\pi/9$ and then $m=2\sin(\pi/6-\lambda)\le2\sin(\pi/18)<\sqrt2-1<D-1$, too short for any mixed pair. Thus there are at most $b+1<n$ minimum pairs.

For $D=\sqrt2$ here, $\lambda=\pi/12$ and $\delta=2\lambda$. We will use the following elementary singleton geometry also below: when the upper list is a singleton $W=X(\omega)=Y(\omega)$, every lower cut endpoint is on the unit circle about $W$. They lie on the lower semicircle in ray order from $W$ by strict convexity; the two end rays span $\pi/3-2\lambda$ since their chord is $L(\lambda,\lambda)=m_*$. In the present case the span is $\delta$, so there are only two lower endpoints. Each closed unit arc about $P,Q$ has parameter span $\pi/3=2\delta$ with both endpoints and its middle single present. Hence $n=7$, and the three nondiameter lengths $m,\sqrt2\,m,1$ occur (use $X(-\lambda),Y(\lambda)$ for the diagonal $\sqrt2\,m$). They cannot all occur eight or more times. This finishes the exception.

## 4. Richness forces a critical step

We may now assume every minimum edge inside $B$ is a polygon side and the total number of minimum pairs is greater than $n$. Write $e$ for the number of polygon sides longer than $m$, and $h$ for the number of mixed minimum pairs. Then
$$
                 b-e+h>b+2,\qquad h\le4.
$$
In particular $e\le1$ and $h\ge3$. If an endpoint $P$ or $Q$ has two minimum neighbors, they occur at parameters $\pm z$ on the opposite closed arc, since $G$ is strictly increasing. They are consecutive there because an intervening point would be closer. If both endpoints have two neighbors, the two indicated sides are different: the arcs share at most one endpoint. So at least one such side has length $m$ (when $h=3$ we have $e=0$). Its endpoints and the corresponding diameter endpoint form an equilateral triangle. Thus
$$
 m=2\sin z=G(z),\qquad D=\cos z+\sqrt3\sin z=2\cos(\pi/3-z).
$$
Here $0<z\le\omega<\pi/3$ and the positive sign follows from $D>1$. Consequently
$$
                  z=\lambda,\quad m=2\sin\lambda,\quad
                  \delta=2\lambda,\quad \lambda\le\pi/12
 \tag{3}
$$
where the last inequality uses $m\le m_*$. Both closed arcs actually contain both parameters $\pm\lambda$. Otherwise $h=3$ and all sides have length $m$, so the arc with only one of them has parameter steps exactly $2\lambda$ and endpoints reaching at least $\lambda$ in each sign, forcing the other parameter too. We conclude $h=4$.

If **neither cut list is a singleton**, all four unsigned endpoint angles are strictly larger than $\lambda$, hence at least $3\lambda$ by (3) and the presence of the four mixed neighbors. Thus $F(3\lambda,3\lambda)\le0$. With $t_0=\tan\lambda$ this is
$$
       3t_0^3+7\sqrt3\,t_0^2+11t_0\le\sqrt3,
$$
by multiplying by $(1+t_0^2)^2/(2t_0)$. The left side already exceeds $\sqrt3$ at $t_0=0.14$, so $\lambda<0.14$ radians. There are at least four singles, and at least one arc contains an angle of absolute value $3\lambda$: all but at most one of the four steps just beyond $\pm\lambda$ are of size $2\lambda$.

If **one cut list is a singleton**, take it to be the upper one. Each of the two closed arcs has span $\omega+\lambda=\pi/3$. At least one has every step equal to $\delta$, so
$$
               \lambda=\frac{\pi}{6k}\qquad(k\text{ an integer},\ k\ge2).
$$
On the other arc all steps are integer multiples of $\delta$, since at most one step differs and the sum is $k\delta$. The case $k=2$ was already handled in §3: the two singles at $+\lambda$ give the exceptional minimum pair. For $k\ge3$ an angle $3\lambda$ occurs on the complete arc. For $k\ge4$ we also have $\lambda<0.14$ and at least four singles ($k-1$ on the complete arc and at least one on the other).

In each remaining case, using the angle $3\lambda$ or its negative gives a realized mixed length
$$
       r=G(3\lambda)=2m\sin(\pi/3+\lambda),
       \qquad m<r<2m\cos\lambda<1 .
 \tag{4}
$$
The formula follows by substitution or by using $Q,X(\lambda),X(3\lambda)$. The strict comparisons hold since $0<\lambda<\pi/12$.

The remaining singleton case $k=3$ needs only counting. There are at most two singles per arc and at most three lower cut endpoints (their ray span at the singleton is $2\delta$ by §3), so $n\le10$. Four nondiameter distances $m,r,2m\cos\lambda,1$ occur, using the two-step chord of the complete arc. For $n\le9$ these cannot all be rich since $4(n+1)>\binom n2$. If $n=10$, both arcs are complete, so $X(3\lambda),Y(3\lambda)$ give also $2m\sin(\pi/3-2\lambda)$, strictly between $m$ and $r$ since $\lambda=\pi/18$. Five rich distances are impossible for $n=10$.

## 5. Counting the new length

It remains to consider $\lambda<0.14$ with $b-c\ge4$. We show $r$ in (4) is rare.

**No pair of singles on opposite arcs has length $r$.** For signed parameters $u,v$ of the two singles let $a=|u+v|/2$. Their horizontal separation is $\cos u+\cos v-D$, which by itself need not be large. Instead use the full distance, writing
$$
 |X(u)-Y(v)|=\left|2\cos a\, e^{\mathrm i(u-v)/2}-D\right|\ge 2\cos a-D .
 \tag{5}
$$
Here complex notation represents the planar coordinates.

For two nonsingleton lists choose the sign $\sigma$ of $u+v$ (either for zero). Then
$$
 a\le (\alpha_\sigma+\beta_\sigma)/2-2\lambda
$$
by spacing. To bound the average $A=(\alpha_\sigma+\beta_\sigma)/2$, note that $|\alpha_\sigma-\beta_\sigma|/2\le\omega-A$. Therefore the separation of the two distinct cut endpoints on that side satisfies
$$
 m^2\le L(\alpha_\sigma,\beta_\sigma)^2
 \le 4\cos^2 A+D^2-4D\cos A\cos(\omega-A)
 =4\sin^2(\omega-A).
$$
Thus $A\le\omega-\lambda$ and $a\le\omega-3\lambda$. In the singleton case, with the singleton above, both single parameters are positive and of the form $\omega-j\delta$ with $1\le j\le k-1$. The same bound $a\le\omega-3\lambda$ follows unless both indices equal one, when the distance is $2m\sin(\pi/3-2\lambda)<r$.

In all other cases (5) gives
$$
 |X(u)-Y(v)|\ge 2\cos(\omega-3\lambda)-D
 =4\sin(3\lambda/2)\sin(\pi/3-5\lambda/2)>r .
$$
For the strict inequality,
$\sin(3\lambda/2)/\sin\lambda\ge(3/2)(1-0.21^2/6)>1.488$,
$\sin(\pi/3-5\lambda/2)>0.866(1-0.35^2/2)-0.175>0.637$,
and $\sin(\pi/3+\lambda)<0.867+0.07$, with $1.488(0.637)>0.937$.

**Every remaining pair in $B$ at $r$ is either a side or spans two sides with its middle vertex in $C$.** Indeed if one endpoint is in $C$ use its cut normal as in §3; for two singles on the same arc use the common partner. The two unit normals differ by at most $1+r<1+4\lambda<1.56<\sqrt{5/2}$. The corresponding shorter sector has width $\Omega$ with $\cos\Omega>-1/4$. A chain of at least three sides could be grouped into three consecutive nonempty vectors each of length at least $m$ in that sector. Their sum must have length greater than $2m$: one can turn each successively to a sector endpoint without increasing the resultant, by choosing the endpoint farthest in angle from the sum of the other two. If all three then coincide in direction the assertion is immediate. Otherwise the two groups have lengths $x\ge2m$, $y\ge m$ and squared resultant strictly greater than $x^2+y^2-xy/2\ge4m^2$ (a convex quadratic with nonnegative partial derivatives at the lower corner). This contradicts $r<2m$, just as in the short-chord argument of [the critical matching count](../critical-matching-three-short-lengths-1910/theorem.md); no matching-size hypothesis from that theorem is used here.

If the middle vertex of a two-step pair were a single, the two sides would lie along the same closed unit arc. Their total angular span is at least $2\delta$ and less than $\pi$, giving a chord at least $2\sin\delta=2m\cos\lambda>r$, impossible.

Finally there is at most one side of length $r$ and at most one two-step pair per possible middle vertex in $C$. Adding at most four mixed pairs from §2, we get
$$
             \#\{\text{pairs of length }r\}\le 1+c+4\le b+1<n .
$$
This proves the theorem.

## Scope and checks

The crossing, pinned-order and short-sector arguments above build on the linked notes; the mixed equilateral mechanism is related to [the matching minimum dichotomy](../matching-diameter-angular-minimum-dichotomy-1871/theorem.md). The unique diameter and the saturation it forces are essential in the present argument. The result concerns the all-orders two-distance question, not the asymptotic number of rare distances. A December 13, 2026 comparison with the linked problem, the primary preprint, and [Davis's active-layer results](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/) did not establish priority. No external peer review or formal proof is claimed.

Run `python3 -B verify.py` with SymPy (tested on 1.14.0) and assertions enabled and compare with [replay.txt](replay.txt). The checks cover identities, strict arithmetic, sample saturation counts and the two smallest complete singleton configurations. They do not replace the analytic argument.
