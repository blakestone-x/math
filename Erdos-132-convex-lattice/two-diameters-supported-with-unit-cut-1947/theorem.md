# Two supported independent diameters in the presence of a unit cut

Let $n\ge19$ distinct sites in the Euclidean plane have diameter $D>1$ and second-largest distinct distance one. Suppose the **entire diameter graph consists of exactly two disjoint edges and isolated vertices**. Write $A$ for the four diameter endpoints, $F$ for all other sites, $B\subseteq F$ for the sites with a unit partner, $I=F\setminus B$ and $b=|B|$, $i=|I|$. A *cut* is a unit pair with both ends in $F$. A distance is *rare* if it occurs on at most $n$ unordered pairs.

**Theorem.** Suppose there is a cut and $i=0$. Then either the unit distance is rare, or some distance among the three shortest distinct distances is rare and strictly below one. In particular, there is a rare distance besides the diameter.

The all-supported assumption $i=0$ is needed only after §1. The argument does **not** infer the diameter graph from richness of the unit distance. Two diameters with a common endpoint, additional diameter edges and sites unsupported by either of the two largest distances are not included in the theorem.

Combined with [the no-cut result](../no-unit-cut-third-rank-1937/theorem.md) and its [classification-dependent finite bridge](../no-unit-cut-third-rank-1937/finite.md), this gives two rare distances for all $n\ge5$ with exactly two disjoint diameter edges and all other sites incident to unit edges. The theorem above does not itself use a small-order classification.

## 1. Two kinds of angular budget

Let $N$ count the unit pairs and assume $N>n$. Put $m$ equal to the minimum distance and $\delta=2\arcsin(m/2)$. Write $C\subseteq B$ for the $c$ cut endpoints, $L$ for the number of cuts, $e$ for the number of unit pairs in $A$.

**Cut order.** A cut crosses every diameter and every disjoint unit pair, in relative interiors. Indeed, place its endpoints at $(\pm1/2,0)$. Every other site is in both unit disks and has first coordinate strictly between $-1/2$ and $1/2$. Any two such sites $x,y$ on the same closed side with $|x_2|\ge |y_2|$ have
$$
    |x-y|^2 < (|x_1|+1/2)^2+x_2^2\le 1 .
$$
Thus the line strictly separates the ends of the tested segment and their projections lie in the open cut. In particular the four sites of $A$ split two on either side, and the only unit pairs within $A$ are among the four cross pairs less the two diameters. So $e\le2$.

The sites of $A\cup C$ are strictly exposed by tangents to the diameter or unit disks at their respective partners. Write one diameter as $P=(0,0),Q=(D,0)$. The second, $RT$, crosses it: otherwise the strict convex quadrilateral would have two diagonals of total length greater than $2D$. Label $R$ above and $T$ below $PQ$. Every site of $(A\cup C)\setminus\{P,Q\}$ has horizontal coordinate strictly between $0$ and $D$. Thus in the upper hull from $P$ to $Q$ the coordinates increase strictly, and in the lower hull from $Q$ to $P$ they decrease strictly: the hull intersects each such vertical line in an interval with $PQ$ in its interior there. List the upper cut endpoints $U_1,\ldots,U_s$ and lower ones $V_1,\ldots,V_t$ in those respective directions. Every cut is $U_j V_k$. Its ends either precede $R,T$ in their respective lists with $R,T$ inserted, or follow both, by crossing of $RT$. Cut cells $(j,k)$ are ordered coordinatewise since disjoint cuts cross.

Each connected component of the cut graph on $C$ is a tree. In the ordered cell list every step increases at least one coordinate, and any strictly increased coordinate gives a vertex not yet used. Thus no added edge can close a cycle. With $g\ge1$ components,
$$
                           L=c-g\ge1.                          \tag{1}
$$

**Occupied ends of support lists.** A site of $B$ is *multiple* if it has at least two unit partners anywhere in the set. For $t\in A$, let $U(t)$ count its multiple unit neighbors in $B$. The unit neighbors of $t$ in $B$ lie on an open semicircle about the ray to its diameter mate: all other site rays at $t$ make acute angles with that ray by the diameter bound. A multiple neighbor has to be first or last in this angular order. Indeed any other partner would be farther from one of the two extremes than from an intermediate site, by angular comparison within the semicircle. This violates the unit bound from every site to $B$. Thus $U(t)\le2$.

At most $b-c$ unit incidences from $A$ to $B$ end at nonmultiple sites since cut ends with an active contact are multiple. Consequently
$$
       U:=\sum_{t\in A}U(t)\ \ge\ N-e-L-(b-c)
        \ \ge\ 5+i+g-e\ \ge\ 4+i.                             \tag{2}
$$

**Normal spacing at the ends of a chain.** For each unit partner $w$ of $x\in B$, the unit vector $x-w$ strictly exposes $x$ among $B$: the entire set $B$ lies inside the closed unit disk about $w$. The total number of these incidences is
$$
                \sum_{x\in B}\deg_1(x)=N-e+L\ge n.             \tag{3}
$$
In particular $b\ge3$. For example, at most $4b+b(b-1)$ such incidences are possible with $b\le2$, fewer than $19$. The polygon of $B$ is strictly convex. Normals at a single vertex occur together on the direction circle, strictly inside its exterior normal cone. Successive ones there differ by angle at least $\delta$ by separation of their partners. For consecutive vertices $x,y$, the side normal lies between their respective groups. Each chosen normal at $x$ makes angle at least $\arcsin(|x-y|/2)\ge\delta/2$ with that side normal: expanding $|y-w|^2\le1$ gives
$$
           (x-w)\cdot(x-y)\ge |x-y|^2/2.
$$
The same holds at $y$. Thus every successive angular spacing in (3) is at least $\delta$, even if there is just one cut. In particular $n\delta\le2\pi$. The more important local consequence is this: for a chain selected by the shorter turn $\Omega<\pi$ of two exposing normals, the side normals lie in a sector of width at most $\Omega-\delta$, by subtracting the two endpoint margins. This applies with any choice of the unit partners.

Independently, the perimeter of the polygon of $B$ is at most $\pi$ by the diameter-one bound and integration of the widths (in each direction the sum of the absolute side projections is twice the width). Hence
$$
                            bm\le\pi.                          \tag{4}
$$

## 2. The threshold and why its exceptional supports are absent

Assume from here that $i=0$, so $b=n-4\ge15$ and $m\le\pi/15<0.21$ by (4). Suppose $m$ is nonrare. We justify the following use of the [matching minimum dichotomy](../matching-diameter-angular-minimum-dichotomy-1871/theorem.md), whose original hypothesis was at least three diameter edges.

Set $p=D^2-1$, $\ell=\sqrt{1-m^2/4}$ and $p_0=m^2/2+\sqrt3\,m\ell$. Adding the two diameter vectors with mutual angle at most $\pi/2$ and regrouping into the two cross vectors gives $D\le\sqrt2$. Thus $m+D<\sqrt3$. The boundary count of §3 of the dichotomy applies: every minimum pair within $B$ is a polygon side. In brief, the two exposing normals differ by at most $m+D$ in vector distance, so the directed sides on the shorter normal chain lie in a sector narrower than $120^\circ$. Any intervening vertex would see the minimum chord under an angle greater than $60^\circ$, impossible.

If $p>p_0$, the unit disk at the unique mate of each endpoint of $A$ confines its minimum-neighbor rays to within strictly less than $30^\circ$ of the mate ray, so each endpoint has at most one minimum neighbor. This gives at most $b+4$ minimum pairs. If $p\le p_0$, then
$$
           D\le\ell+\sqrt3\,m/2<1.177,\qquad p<0.386.
$$
Indeed the first bound increases with $m$ here, and $\ell\le1-m^2/8$. The lens and §2 of the dichotomy use no further diameter edge. To check the larger size allowance than its original (2), the two strict tests after (6) there are now $m+p<1$ and $(1-m)^2+(1-m)>p$, both valid. The remaining angular and radial comparisons use only $m<1/2$, the strict inequality $p<p_0$ and uniqueness of mates. Thus if $p<p_0$ each site has at most two minimum neighbors, again impossible. At equality §3 and part 4 likewise apply: the projected separation $p_0/m=\sqrt3\ell+m/2>D$ excludes minimum pairs within $A$, and the final endpoint exclusion uses $m<1/(2\sqrt3)$, both still true. We obtain
$$
        D=\ell+\sqrt3\,m/2,\quad p=\sqrt3 Dm-m^2,             \tag{5}
$$
no minimum pair in $A$, at most two minimum neighbors for each site of $A$, and if two, an equilateral triangle of side $m$ with both other vertices in $B$ and unit distance from its mate. Also some marked side of such a triangle extends to another minimum side in $B$, as in part 4 there.

**Unique support at a mixed minimum.** If $a\in A$, $x\in B$ and $|ax|=m$, the only unit neighbor of $x$ is the mate $t$ of $a$. In fact the lens calculation of the [critical support theorem](../matching-diameter-critical-threshold-1894/theorem.md) through its equilateral-triangle step uses only the first diameter $at$ and uniqueness at its ends: if $w\ne t$ is another unit neighbor of $x$, then $t,w,x$ form a unit equilateral triangle. If $w\notin A$, the two endpoints of the second diameter lie in the intersection of all three unit disks of this triangle, a region of diameter one by the projection argument there. Thus any such $w$ is in $A$. In particular $x$ cannot be a cut endpoint. But then an existing cut is disjoint from all three vertices $t,w,x$ and must cross all three sides, impossible because its line cannot strictly separate the ends of each of the three sides. This proves uniqueness, since $x$ has a unit neighbor. It also proves that different mixed minimum pairs have different $B$-endpoints, by the matching.

## 3. Three lengths, or a rigid turn

We use the [three-short-length estimate](../critical-matching-three-short-lengths-1910/theorem.md). We give the transfer in detail because for four active endpoints we need both the short-sector estimate and the common-neighbor bound slightly beyond their original size range.

For a pair in $B$ at distance at most $2m$, choose exposing normals $v_x=x-w_x$, $v_y=y-w_y$. Then $|v_x-v_y|\le D+2m$. If $m\le0.18$, (5) gives $D\le 2/\sqrt3$ and $D+2m<1.524$, so the shorter normal turn $\Omega$ has cosine greater than $-1/5$. For $0.18<m<0.21$ we have $D+2m<1.597$, so $\cos\Omega\ge1-1.597^2/2>-\sin(0.3)$ and $\Omega<\pi/2+0.3$ (radians). Subtracting the endpoint margins in §1 gives a side sector of width at most $\Omega-\delta<\pi/2+0.12$, again with cosine greater than $-1/5$. The three-vector argument under “Short chords” in the linked estimate now applies: every pair in $B$ at distance at most $2m$ spans at most two sides on that chain. Indeed three nonempty consecutive sums, each of length at least $m$, may be turned successively to sector extremes without increasing the resultant. If they split between the extremes the squared length exceeds the minimum of $x^2+y^2-2xy/5$ on $x\ge2m,y\ge m$, namely $21m^2/5$; without splitting it is at least $9m^2$.

In $A$ every pair at distance at most $4m$ is automatically consecutive because the diagonals are diameters. No three vertices of the four-cycle are pairwise consecutive. Opposite sides of lengths $h,H$ satisfy $hH\ge p$ by the two unit cross bounds as in (2) of the linked estimate. Thus any point of $B$ is within $2m$ of at most two active sites, and such a pair forms a side.

**Three common neighbors per side.** For $m\le0.18$, all scale estimates (1) of that proof hold by (5), since $m<1-\sqrt{2/3}$. Its common-neighbor calculation uses only those bounds, the cross inequalities, uniqueness of mates and the unit normals exposing $B$, so at most three points of $B$ lie within $2m$ of both ends of such a side. We now prove the same for $0.18<m<0.21$ using an angular margin.

Write the side as $ij$, let $t=h/m$, $e_0=(j-i)/h$, $u_i=(i-t_i)/D$ where $t_i$ is the mate, and similarly for $j$. Put
$$
 C_0=\frac D2-\frac{2m(1+m)}D,\qquad
 W=\frac{p+h^2}{2Dh}=\frac{\sqrt3}{2t}+\frac{(t-1/t)m}{2D}.
$$
Here $t\in[p/m,4]$, since $H\le1$, and $p/m=\sqrt3\ell+m/2>1.8$. Directly from (5) we have $D\ge1+0.839m$ (use $\ell>0.994$ in $1-\ell=m^2/[4(1+\ell)]$), and $C_0>0.15$ by substituting this lower bound. Indeed $(1+0.839m)/2-2m(1+m)/(1+0.839m)$ decreases up to $0.21$ since $m(1+m)/(1+0.839m)$ has derivative at least one. Also $0<W<0.6$ by convexity in $t$ and its endpoint values $D/2$, $\sqrt3/8+15m/(8D)$.

For a common neighbor $z\in B$ choose a unit partner $w_z$ and its exposing normal $v_z$. As $w_z\ne i,j$, we have $|t_i-w_z|,|t_j-w_z|\le1$. Thus $|v_z-Du_i|\le1+2m$ and likewise for $j$. The cross constraints give
$$
 v_z\cdot u_i,\ v_z\cdot u_j\ge C_0,\qquad
 u_i\cdot e_0\le-W,\quad u_j\cdot e_0\ge W .
$$
For two distinct common neighbors $z,z'$, their normals belong to the same open semicircle about $u_i$. On the shorter arc between the normals there is a unit vector $v$ perpendicular to $z-z'$, since their dot products against that difference have opposite signs. Each absolute dot product against the normalized difference is at least $|z-z'|/2$ by expanding the respective disk bounds. Thus $v$ lies at angular distance at least $\delta/2$ from both normals. In the angular interval of radius $\arccos(0.15)$ about either $u_i$ or $u_j$, it is therefore at distance at most $\arccos(0.15)-\delta/2$ from the center. It follows that
$$
         v\cdot u_i,\ v\cdot u_j\ge
         0.15\ell+\sqrt{1-0.15^2}\,m/2>0.23 .
$$
Put $C_1=0.23$. By measuring angles from $e_0$ and $-e_0$ using $u_i,u_j$, the angle of $v$ to either direction is at least $\arccos(-W)-\arccos C_1$. The absolute projection of $z-z'$ onto $e_0$ is consequently at least
$$
    m F(W),\qquad F(W)= C_1\sqrt{1-W^2}+W\sqrt{1-C_1^2}.
$$
But the interval of projected positions has length $(4-t)m$. We have $0<F'(W)<1$ on $0<W<0.6$ and $W_t\ge-\sqrt3/(2t^2)$, so $t+3F(W)$ increases with $t$. At $t=p/m>1.8$, $W=D/2>0.57$; hence
$$
        t+3F(W)>1.8+3(0.23\cdot0.82+0.57\cdot0.97)>4 .
$$
Four projected positions do not fit. This proves the common-neighbor bound throughout.

For clarity the count gives at most $2b$ pairs within $B$, and charging a first mixed pair per site of $B$ uses at most $b$ more. Each additional mixed pair charges a common-neighbor side. Each opposite pair of sides gets at most six such charges including any active side of length at most $2m$ charged to itself: if one side is that short, the other exceeds $4m$ since $p=\sqrt3 Dm-m^2\ge\sqrt3 m>8m^2$ by (5) and $D\ge1+0.839m$. Hence the total number of pairs at most $2m$ is at most $3b+12=3n$. If there are at least three distinct lengths at most $2m$, one of the three shortest is rare.

Otherwise there are exactly two:
$$
                 m,\qquad d=2m\cos(\pi/12).
                 \tag{6}
$$
Indeed the extension pattern of §2 has two distances strictly bigger than $m$ and at most $2m$, from the extending vertex to the other two vertices of the equilateral triangle. They must be equal; the extending ray points opposite the triangle's internal bisector, giving (6), as in the final section of the three-short-length estimate.

Let $k$ count the polygon sides of $B$ longer than $m$. Every pair of successive $m$-sides makes an exterior turn of $\pi/6$: the two-step chord must be $d$ because all minimum pairs inside $B$ are sides. Conversely, a two-step chord of length $d$ in the short sector above must use two $m$-sides. If one length is at least $d$ and the other at least $m$, the squared resultant is greater than $d^2+m^2-2dm/5>d^2$ by the sector bound and minimization of $x^2+y^2-2xy/5$ on $x\ge d,y\ge m$ (its partial derivatives are positive at the lower corner).

Thus $k>0$ since $b>12$. Let $z$ count vertices incident to two sides longer than $m$. There are exactly $T=b-2k+z$ turns between two minimum sides, and $T\le11$ since at least one turn is uncounted and positive. Hence $k\ge2$, and if $k=2$ then $z=0$, using $b\ge15$. There are at most
$$
               T+k=b-k+z                                     \tag{7}
$$
pairs of length $d$ within $B$: one per such turn and at most $k$ sides.

## 4. Occupied ends consume short extensions

Call an endpoint of $A$ with two minimum neighbors a *triangle owner*, and let $V$ count these owners. There are at most $4+V$ minimum pairs between $A$ and $B$. Consequently
$$
          b+4 < b-k+4+V,\qquad V\ge k+1 .
$$
Thus $k=2$ or $3$, and $V\ge3$.

First, if $a$ is a triangle owner with mate $t$ and mixed minimum neighbors $y,z$, any site $x$ at distance $d$ from $a$ must be a minimum neighbor of $y$ or $z$. Indeed $|tx|\le1$ gives
$$
 \cos\angle tax\ge\frac{p+d^2}{2Dd}\ge\frac{\sqrt3 m}{2d}>\cos(5\pi/12).
$$
The two rays from $a$ to $y,z$ are at $\pm\pi/6$ from the mate ray. One is therefore within $\pi/4$ of $ax$. By the cosine law its endpoint is strictly closer than $d$ to $x$, so at distance $m$ by (6). The site $x$ cannot be in $A$ by the unique mixed support in §2. Thus there is no pair of length $d$ within $A$, since at most one active site is not a triangle owner.

We show that $a$ has at most $2-U(t)$ neighbors at distance $d$. Any such neighbor is a possible extension of $yz$ by an $m$-side in the polygon of $B$, one at each end. The unit contacts in $B$ of $t$ form a consecutive list in that polygon, in angular order. To see this, take two of the contacts. Their radial normals about $t$ strictly expose them and differ by less than $\pi$. The polygon chain on that angular interval is on the circular-cap side of the chord between the two contacts, inside the unit disk about $t$. Every other unit disk centered at a site and containing both contacts contains that cap, strictly except possibly at the endpoints: it cuts the unit circle about $t$ in a short arc containing them, with the intervening open arc strictly inside, and the disk is strictly convex. Thus any intermediate vertex, having a unit partner, must also be a contact with $t$. Order follows from the exposing normals.

Now $y,z$ are nonmultiple by §2, and consecutive on this list since a site on their short unit-circle arc would be closer than $m$. Each of the $U(t)$ multiple contacts is an extreme of the list by §1, so each ensures another contact immediately beyond $yz$ on its respective side. Such an adjacent contact cannot extend $yz$ by an $m$-side: its distance to the farther of $y,z$ would be $2m\cos(\delta/2)$, strictly between $d$ and $2m$ by $m<0.21$ and (6), impossible. This proves the claimed loss of one extension per occupied end.

At any nonowner $a\in A$ there are at most two neighbors in $B$ at the fixed distance $d$. As in §1, all rays to sites from $a$ are in an open semicircle about the mate ray. An intermediate target on this radius would have a unit witness distinct from $a$, farther from one of the two extreme targets, impossible. Summing and using (2), the mixed count at $d$ is at most
$$
      8-\sum_{a\text{ triangle owner}}U(t_a)
         \ \le\ 8-U+2(4-V)\ \le\ 4+2(4-V),                  \tag{8}
$$
where $t_a$ denotes the mate of $a$.

If $V=4$, (7) gives at most $b$ pairs in $B$ since $z\le k$, and (8) supplies at most four more. If $V=3$, then $k=2$, $z=0$, so (7) gives at most $b-2$ and (8) at most six. In both cases $d$ is rare. This proves the theorem.

## Dependencies and diagnostics

The argument extends selected proofs, **not their original statements**, to a two-edge matching under the stated assumptions. The exact SHA-256 digests of the proof files used above are:

* [1871](https://github.com/blakestone-x/math/blob/e3544d1d890c134be5774cfb04c80215593b7579/Erdos-132-convex-lattice/matching-diameter-angular-minimum-dichotomy-1871/theorem.md), sections 1–3: c1ea6de99ab8a96d9be7c4b8febf43f4f0c39c13a376a7eee3c5fa9a0efa92f4.
* [1894](https://github.com/blakestone-x/math/blob/0e1b3d6dce04d82b64e111487c604ad28b819c73/Erdos-132-convex-lattice/matching-diameter-critical-threshold-1894/theorem.md), lens and three-disk calculation only: ff6f8ce7f49cd5ba78582d03efe8e757e592b295704f3667809a5c0cc4155b5d.
* [1910](https://github.com/blakestone-x/math/blob/f46e91b896ed256263de1d3caefb60a7483fc7f6/Erdos-132-convex-lattice/critical-matching-three-short-lengths-1910/theorem.md), sector proof, common-neighbor and opposite-side counts, two-rank obstruction: f3ae98657635c6e6af21120f659f46111783128855252581444014310b4b63e5.

The mechanism of tracking triangle owners is related to the [three-edge proof](../three-supported-diameter-edges-1922/theorem.md); the occupied-end debit here instead uses the presence of a cut. Run **python3 -B verify.py** and compare with [replay.txt](replay.txt) for exact elementary size, ordered-cell and budget diagnostics. These checks supplement the proof. No priority claim, formal proof or external peer review is asserted.
