# Mixed minimum edges under a strict squared-distance gap

Let a finite set of distinct planar sites have two largest distinct distances $D>1$ and $1$, minimum distance $m$, and at least **two** nontrivial components in the graph of diameter pairs. Write
$$
 \sigma=D-1,\qquad p=D^2-1,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Assume
$$
       1<D\le1.10,\qquad m<w,
       \qquad\text{equivalently for the gap, } p>m^2+\sqrt3m .
$$
Let $A$ consist of the diameter endpoints, $B$ of all other sites having a unit partner, and $I$ of the remaining sites. We call $B\cup I$ inactive. A unit support of $X\in B$ means any site $R$ with $RX=1$. The support need not initially be active. A minimum edge joins two sites at distance $m$.

**Theorem (mixed minimum structure).**

1. Minimum edges between $A$ and the inactive sites form a matching. If $PX=m$ for $P\in A,X\in B$, every unit support of $X$ is a diameter mate of $P$.
2. Each $Y\in I$ has at most three minimum neighbors in $A\cup B$. Those $Y$ with three form an independent set in the minimum graph on $I$. Thus for $i=|I|$, if $G_I$ is the minimum graph induced on $I$ with minimum vertex-cover size $\tau(G_I)$, then
$$
               e_m(I,A\cup B)\le 3i-\tau(G_I).
$$
3. The minimum graph on $B$ has maximum degree two and no cycle on at most ten vertices.
4. If $X,Y\in B$ have unit supports $U,V$ respectively with $UV=D$, then $XY>2m$.

Here $e_m(L,L')$ counts unordered minimum pairs between disjoint classes. These are structural assertions, not an unconditional bound on the total minimum multiplicity. No assumption on the third-largest distance, absence of inactive unit pairs, or acyclicity is needed. The [nonagon application](theorem.md) uses parts 1–3, not part 4.

## 1. A contraction at a diameter

We use the elementary cap lemma of [2120 §1](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md), not its four-component theorem: if $UV=D\in(1,5/4)$ and $JU=JV=1$, the common intersection of the three closed unit disks at $U,V,J$ has diameter at most one.

Consequently, no point $Z$ in the convex hull of the inactive sites can have $JZ<\sigma$. Indeed, choose a diameter edge in a component different from that of $UV$. Its ends are within one of both $U,V$ by the component condition, and within one of every inactive site and thus of $Z$. Contract both ends toward $J$ with factor $1/(1+JZ)$. They remain in the unit disks at $U,V$ by convexity since these contain $J$, and enter the disk at $J$. Their new separation $D/(1+JZ)>1$ contradicts the cap lemma.

The identity $w^2+\sqrt3w=p$ and $w>\sigma$ give
$$
 w<2\sigma/\sqrt3<.116.
$$
Whenever $m\ge\sigma$, put $\eta=m-\sigma$. Then $0\le\eta<.155\sigma$ and $\eta<.134m$. In this case an inactive site $Z$ cannot satisfy
$$
       1-\eta\le UZ,VZ\le1\qquad(UV=D).                  \tag{1}
$$
To check this put $U,V=(\mp D/2,0)$ and reflect so $Z=(x,y)$ has $y\ge0$. For $H=\sqrt{1-D^2/4}>.835$ take $J=(0,H)$. Subtracting the squared distance equations gives $|x|\le\eta/D\le\eta$. Their mean yields $H^2-2\eta\le y^2\le H^2$, since $x^2\le\eta^2$. Hence $y>.81$, $H-y\le1.23\eta$ and $JZ\le1.59\eta<\sigma$, impossible. This also works when $\eta=0$.

## 2. Active-inactive minimum edges

Suppose $PX=m$ with $P$ active, $X$ inactive. For any diameter mate $U$ of $P$ we have
$$
                D-m\le u=UX\le1
$$
so $m\ge\sigma$. The two angles satisfy
$$
 \cos\angle UPX\ge\frac{p+m^2}{2Dm}>
                 \frac{\sqrt3+2m}{2D}>\frac{\sqrt3}2 ,
 \qquad
 \cos\angle UXP\le\frac{1+m^2-D^2}{2m}<-\frac{\sqrt3}2.       \tag{2}
$$
The last bound uses that $(u^2+m^2-D^2)/(2mu)$ increases in $u$. Thus all inactive minimum neighbors of $P$ are within $\pi/6$ of the same ray $PU$; two of them would be less than $m$ apart.

If $RX=1$, suppose for a contradiction that $PR\le1$. Then $R$ is distinct from $P,U$. The case $UR=D$ violates (1). Otherwise $UR\le1$ yields
$$
 \angle UXR\le\arccos(u/2)\le\pi/3+\eta/\sqrt3
                              <\pi/3+.08m
$$
by the derivative bound on $[u/2,1/2]$. Thus $\angle RXP>\pi/2-.08m$, whereas $PR\le1$ requires $\angle RXP\le\arccos(m/2)\le\pi/2-m/2$. This proves the support assertion.

We next exclude another active $Q$ at distance $m$ from $X$. If $P,Q$ share a diameter mate $U$, they are intersections of the circle of radius $D$ about $U$ and the circle of radius $m$ about $X$. The cosine at $U$ is
$$
         \cos\angle XUP=(D^2+u^2-m^2)/(2Du).
$$
It decreases for $u\le1$ since $D^2-m^2>1$, and is positive. Hence the squared separation of the intersections is at most its value at $u=1$, namely
$$
         4D^2-(D^2+1-m^2)^2=4m^2-(p-m^2)^2<m^2 .
$$
This is impossible. Without a common mate choose $PU=QV=D$. Then $P,Q,U,V$ are distinct since $PQ\le2m<D$, and $PV,QU\le1$. The case $UV=D$ violates (1). For $UV\le1$, Ptolemy's inequality gives
$$
         D^2\le PQ\cdot UV+PV\cdot QU\le PQ+1.
$$
Consequently
$$
 \angle PXQ>2\arcsin((\sqrt3+m)/2)\ge 2\pi/3+2m
$$
by the derivative of arcsine starting at $\sqrt3/2$. Yet
$$
 \angle UXV\le 2\arcsin(1/[2(D-m)])<\pi/3+.2m .
$$
Indeed for two radii $u,v\ge D-m$ the squared opposite side is $(u-v)^2+4uv\sin^2(\angle UXV/2)$; also $D-m>1-.134m>.984$, and the derivative of arcsine is less than $1.17$ up to $.509$. By (2) the rays $XP,XQ$ deviate by less than $\pi/6$ from the opposites of $XU,XV$, contradicting the lower bound. This proves part 1.

## 3. Outward directions

Use degrees for angles in this section and the next. For each $X\in B$ choose one support $R$, and use the outward normal $N_X=X-R$ of length one. It strictly exposes $X$ against **all inactive sites**, because for any distinct inactive $W$,
$$
                  N_X\cdot(X-W)\ge |X-W|^2/2>0 .
$$
For $P\in A$ take $N_P=P-U$ of length $D$ for any diameter mate $U$. We do not assume a $B$ normal exposes its site against active sites.

For any two chosen normals the vector difference has length at most $D$ plus the separation of their sites. Their lengths are at least one, so their smaller angular difference $\gamma$ satisfies $2\sin(\gamma/2)\le |N-N'|$. In particular:

* For minimum neighbors of a common site the normals fit in an open arc shorter than $90^\circ$, since $D+2m<1.332<\sqrt2$.
* For minimum neighbors of two sites a minimum step apart, all the normals fit together in an open arc shorter than $94^\circ$, since $D+3m<1.448<2\sin47^\circ$.

Here and below, pairwise angular distances below a bound $c\le120^\circ$ imply containment in an arc of length less than $c$: unwrap around one direction in $(-c,c)$, where extreme separation is less than $2c\le360^\circ-c$ and so cannot use the long way around. In the first bullet, for a pair of one active and one supported inactive normal, a sharper bound is $\gamma<79^\circ$:
$$
  \cos\gamma\ge\frac{1+D^2-(D+2m)^2}{2D}
     =\frac1{2D}-2m-2m^2/D>.195>\cos79^\circ .
$$
For the decimal angular comparisons one may use $3.14<\pi<22/7$ and $x-x^3/6\le\sin x\le x$ for $0\le x\le.2$ in radians, in particular for $4^\circ,10^\circ,11^\circ$.

If several inactive neighbors lie on the minimum circle about $Y$, their ray angles at $Y$ are separated by at least $60^\circ$. For a neighbor in $B$, strict exposure implies its normal direction is strictly nearest to its own ray among these rays: maximize the dot product at fixed radius. Thus the normal belongs to the interior of that ray's angular cell, bounded by the bisectors of the two adjacent circular gaps.

### The minimum graph of B

If $X\in B$ had three $B$ neighbors, all three rays would lie in the open semicircle facing $-N_X$. Write them as $0,\alpha,\lambda$ with $\lambda<180^\circ$ and each gap at least $60^\circ$. Then the direction of $-N_X$ lies between $\lambda-90^\circ$ and $90^\circ$, and the middle neighbor's normal lies between $\alpha/2$ and $(\alpha+\lambda)/2$. The difference is at most $60^\circ$, so that normal is at least $120^\circ$ from $N_X$, impossible by the vector distance bound with site separation $m$.

No cycle of length $t\le10$ occurs. All its vertices are strictly exposed in their convex hull. Its edges cannot cross: at a crossing the strict triangle inequalities give two opposite sides of total length less than the two diagonals $2m$, impossible. A simple noncrossing cycle through points in strictly convex position follows their cyclic order, since a diagonal would leave vertices on both sides and the return path would have to cross it. Normals of cycle vertices occur in that same order, each strictly inside its vertex's outward cone. Every interior angle is at least $60^\circ$ (the two incident sides have length $m$), so every cone has width at most $120^\circ$. The gap between normals at consecutive vertices is less than the sum of their two cone widths, hence less than $240^\circ$. But any two cycle vertices are at most $5m$ apart along the cycle. Since $D+5m<1.68<\sqrt3$, the normals fit in an arc shorter than $120^\circ$, requiring a gap greater than $240^\circ$. This proves part 3.

## 4. Three contacts force a deficit next door

Consider a site $Y\in I$. Four $B$ neighbors are impossible: their four angular cells each have width at least $60^\circ$, so an arc of normals meeting all four interiors would traverse at least two entire cells, contradicting the $90^\circ$ bound. Here only the four chosen rays are used to form the cells.

For three $B$ neighbors, order their rays according to the cells traversed by the short normal arc, and take lifts $0,\alpha,\lambda$ in that order, $0<\alpha<\lambda<360^\circ$. The arc crosses $\alpha/2$ and $(\alpha+\lambda)/2$, so $\lambda<180^\circ$. A fourth contact from $A$ would have its normal direction strictly between $0$ and $\lambda$, because
$$
      (\alpha+\lambda)/2-90^\circ\ge0,\qquad
                    \alpha/2+90^\circ\le\lambda .
$$
Its ray would be within $30^\circ$ of that interval by (2), so outside the interval it would violate separation from an endpoint; inside it would need a gap of at least $120^\circ$, impossible since the other gap is at least $60^\circ$. By part 1 there is at most one active neighbor, so this proves the degree bound of three.

Call $Y$ saturated when it has three minimum neighbors in $A\cup B$. Suppose two saturated $I$ sites $Y,Z$ form a minimum edge. Take the midpoint direction $v$ of the common arc of their six contact normals, counting a shared contact as needed. All are within $47^\circ$ of $v$. We show the ray $YZ$ makes an angle greater than $90^\circ$ with $v$ in both possible types of saturation.

* **Three B neighbors.** With the preceding lifts,
$$
       (\alpha+\lambda)/2-47^\circ<v<\alpha/2+47^\circ.
$$
Indeed the common arc crosses the same two cell boundaries: the first and last normals have the same short oriented interval, of length below $90^\circ$. Since $\alpha,\lambda-\alpha\ge60^\circ$, $v$ lies within $17^\circ$ of $\lambda/2$. The ray to $Z$ cannot enter either of the two inner gaps, each shorter than $120^\circ$, and must stay at least $60^\circ$ from the endpoints. Thus its angle from $\lambda/2$ is at least $\lambda/2+60^\circ\ge120^\circ$, as required.

* **One active P and two B neighbors.** Set the direction of $N=N_P$ to zero. Every other inactive minimum neighbor $W$ of $Y$ satisfies
$$
  \frac{N\cdot(W-Y)}{Dm}
     \le 1-\frac{p+m^2}{2Dm}<1-\frac{\sqrt3}2<\cos80^\circ .
$$
Indeed $|U-W|\le1$ implies $N\cdot(P-W)\ge(p+|P-W|^2)/2$, and $|P-W|\ge m$. So each such ray has absolute angle greater than $80^\circ$ in the lift $(-180^\circ,180^\circ]$. A $B$ ray has absolute angle below $169^\circ$: its normal is within $79^\circ$ of zero and within $90^\circ$ of its own ray by exposure against $Y$.

  A $B$ ray on the positive side cannot lie beyond another positive inactive ray. For if their angles are $\beta>\gamma>80^\circ$, $\beta<169^\circ$, the $B$ normal at angle $s\in(-79^\circ,79^\circ)$ satisfies $0<\gamma-s<\beta-s<90^\circ$: the last inequality follows from exposure against $Y$ and $\beta-s<248^\circ$. It would therefore prefer the nearer ray, contrary to strict exposure. Reflect on the negative side. Thus the two $B$ rays occupy opposite sides. The ray to $Z$ on either side must lie beyond the corresponding $B$ ray by at least $60^\circ$, so is more than $140^\circ$ from zero (the antipodal ray also qualifies). Since $v$ is within $47^\circ$ of zero this again gives the claim.

Reversing $Y,Z$ would require both opposite rays to make obtuse angles with $v$, a contradiction. Saturated vertices are independent. The nonsaturated vertices cover the minimum edges in $I$, and each loses at least one of the three contacts, proving part 2.

## 5. A two-step obstruction

Let $UX=VY=1$, $X,Y\in B$ and $UV=D$. Assume $XY\le2m$. In the coordinates of (1), the two unit-circle conditions and $VX,UY\le1$ put $X$ at horizontal coordinate $a\ge0$ and $Y$ at $-b\le0$ with $a+b\le2m<.232$. Both heights have absolute value greater than $.62$ since $D/2+.232\le.782$, and must have the same sign. Reflect so both are positive.

The vertical drop of $X$ from $J=(0,H)$ is
$$
 f(a)=H-\sqrt{1-(D/2+a)^2}\le.66a+1.2a^2 .
$$
Indeed $H-.66a-1.2a^2>0$; squaring uses $1.32H>1.10$ and $2.4H>1+(.66+1.2\cdot.232)^2$. Likewise for $Y$. If $a+b=0$ the sites are at $J$, impossible by §1. Otherwise the point on $XY$ of horizontal coordinate zero has distance to $J$ at most
$$
 \frac{bf(a)+af(b)}{a+b}
       \le .66m+1.2m^2<\sigma ,
$$
using $ab\le(a+b)^2/4$ and $m<2\sigma/\sqrt3<.116$. This contradicts the same convex-hull obstruction of §1 and proves part 4. $\square$
