# An angular dichotomy for the minimum distance with independent diameters

Let a finite planar set of $n$ distinct sites have second-largest distance one and diameter $D>1$. Suppose the **entire** diameter graph consists of at least three disjoint edges and isolated vertices. Let $A$ be its endpoints, $B$ the other sites having a unit neighbor, $H=A\cup B$, and $I$ the remaining sites. Call $H$ active. Let $m$ be the minimum distance of the whole set. Write $e_m(U)$ for the number of unordered pairs of sites in $U$ at distance $m$.

**Theorem.** Suppose $0<m<1/2$. Set
$$
 p=D^2-1,\qquad \ell=\sqrt{1-m^2/4},\qquad
 p_0=m^2/2+\sqrt3\, m\ell.
$$

1. If $p<p_0$, each site in $H$ has at most **two** neighbors in $H$ at distance $m$.
2. If $p>p_0$, each site of $A$ has at most **one** neighbor at distance $m$, even counting $I$, and $e_m(B)\le |B|$.
3. Thus for $p\ne p_0$ we have
   $$
      e_m(H)\le |H|,\qquad e_m(A\cup B\cup I)\le n+5|I|-e_m(I).
      \tag{1}
   $$
   In particular if all sites are active, $m$ and $D$ are two rare distances, meaning each occurs on at most $n$ unordered pairs. If all sites are active and $n\ge13$, the size condition $m<1/2$ is automatic.
4. At $p=p_0$, each endpoint has at most two minimum neighbors and none in $A$. If $e_m(H)>|H|$, there exist an endpoint $a$, its diameter partner $t$, and **three distinct** sites $y,z,x$ of $B$ with
   $$
        ay=az=yz=yx=m,\qquad ty=tz=1,\qquad
        m<\min(xa,xz)\le\sqrt{2+\sqrt3}\,m.
   $$
   In particular the critical triangle $ayz$ lies on an $m$-edge $yz$ of $B$ with an extension $yx$ to another $m$-edge. The occurrence of such a pattern is not asserted sufficient for excess.

No common midpoint, support of points of $I$, regularity, hull count or bound on the number of distinct lengths is assumed. This is a restricted all-orders statement, not a solution of [Erdős–Pach #132](https://www.erdosproblems.com/132). In particular a shortest pair incident to an inactive point need not be represented inside $H$.

## 1. Preliminaries and a unit lens

Each of three distinct diameter lines has a direction modulo $\pi$. Two make an angle $\theta\le\pi/3$. Add their diameter vectors oriented at this angle and regroup as two cross-pair vectors. Both have length at most one since the diameter edges form a matching. Hence
$$
             2D\cos(\theta/2)\le2,\qquad D\le2/\sqrt3,\quad p\le1/3 .
             \tag{2}
$$
The partner of a diameter endpoint is its unique diameter neighbor.

For the small-distance condition, the sites in $A$ are in strictly convex position, exposed by tangents to diameter disks about their partners. The sites of $B$ are in strictly convex position as well: every closed unit disk about a unit neighbor of a site of $B$ contains all of $B$, so its tangent exposes that site. The perimeters of the two polygons are at most $\pi D,\pi$ respectively. Indeed, integrating the sum of absolute side projections over directions from zero to $\pi$ gives twice the perimeter; for each direction this sum is twice the projected width. Use a doubled segment for two points. If $m\ge1/2$, then $|A|\le2\pi D<8$ and is even, and $|B|\le6$ (also for $|B|\le1$). Thus $|H|\le12$.

For the rest assume $0<m<1/2$. Write
$$
             \phi=\arccos(m/2),\qquad \pi/3<\phi<\pi/2 .
$$
The critical identities are
$$
 1+p_0=(\ell+\sqrt3 m/2)^2,\qquad
 \cos(\phi+\pi/3)=\frac{m^2-p_0}{2m}.                  \tag{3}
$$

**Lens.** Place $x=0$, $t=(T,0)$, $T\ge1$. Let $|w|\le1$, $|w-t|\le1$, and $y=m(\cos\alpha,\sin\alpha)$ with $0\le\alpha\le\phi-\pi/3$. Then $|y-w|\le1$. Equality requires
$$
 T=1,\quad \alpha=\phi-\pi/3,\quad w=(1/2,-\sqrt3/2).
 \tag{4}
$$
Indeed the disk conditions imply $|w-(1,0)|\le1$ by convexity, strictly if $T>1$ by strict convexity of the squared norm. For first coordinate $\xi\in[0,1]$ of $w$ the distance to $y$ is maximized at the bottom of the unit lens. For $\xi\le1/2$ the resulting square is
$$
 2\xi(1-m\cos\alpha)+m^2+2m\sin\alpha\sqrt{2\xi-\xi^2};
$$
for $\xi\ge1/2$ it is
$$
 1-2m\xi\cos\alpha+m^2+2m\sin\alpha\sqrt{1-\xi^2}.
$$
These are strictly increasing and strictly decreasing, respectively. The maximum at $\xi=1/2$ is $1+m^2-2m\cos(\alpha+\pi/3)\le1$. Equality requires the displayed $\alpha>0$ and the lower corner, proving (4).

## 2. The lower side of the threshold

Suppose $p<p_0$. Fix any $x\in H$ as origin and a farthest point $t$ for $x$; choose its ray as angle zero. Let $T=|t|$, equal to $D$ for $x\in A$ and one for $x\in B$. Any minimum neighbor $z$ has angle in absolute value at most
$$
 \begin{cases}
 \arccos((p+m^2)/(2Dm))<\phi,& x\in A,\\
 \arccos((m^2-p)/(2m))<\phi+\pi/3,&x\in B .
 \end{cases}
 \tag{5}
$$
For the first row use $|t-z|\le1$ because $t$ already has partner $x$; the strict comparison follows from $p>(D-1)m^2$. If the cosine lower bound exceeds one, there are no such neighbors. In the second row use $|t-z|\le D$ and (3). Thus the backward ray is empty.

Split into the two sides of the forward ray, assigning the ray to just one side. Suppose $y,z\in H$ are minimum neighbors on the same side, reflecting if necessary so their angles satisfy $0\le\alpha<\beta$. The minimum separation gives $\beta-\alpha\ge\pi/3$. Take **any** farthest point $w$ of $y$, so $|w-y|\ge1$. Notice $w\ne x,y,z$ since $2m<1$.

**Center $x\in A$.** We have $\alpha<\phi-\pi/3$ and $|t-y|<1$ by the first cosine bound and $\alpha<\beta$. Hence $w\ne t$, so both $|w|$ and $|w-t|$ are at most one by the diameter matching. The lens gives a contradiction.

**Center $x\in B$, with $|t-z|\le1$.** Now $\beta\le\phi$, $\alpha\le\phi-\pi/3$, $|w|\le1$ and $|t-y|<1$. If $|w-t|\le1$, the lens forces (4) and $\beta=\phi$. But then
$$
 |w-z|^2=1+m^2-2m\cos(\phi+\pi/3)=1+p_0>D^2 .
$$
Thus $|w-t|=D$. Then $|w-z|\le1$ by the matching, since $z\ne t$. Put $r=|w|\in[1-m,1]$, let $\gamma\in[-\pi,\pi]$ be its angle, and write $\theta=(\alpha+\beta)/2$. The inequality $|w-z|\le|w-y|$ gives $w\cdot(z-y)\ge0$. The direction of $z-y$ is $\theta+\pi/2$, so
$$
                 \gamma\ge\theta\quad\text{or}\quad\gamma\le\theta-\pi.
                 \tag{6}
$$
If $\gamma\ge\theta$ then $\cos(\gamma-\alpha)\ge\cos\gamma$. Since $2r\cos\gamma=r^2-p$,
$$
 1\le |w-y|^2\le (1-m)r^2+m^2+mp\le1-m+m^2+mp<1
$$
by (2) and $m<1/2$. Otherwise $\theta\le\phi-\pi/6<\pi/3$, giving $p=r^2-2r\cos\gamma>r^2+r>1/3$, again impossible.

**Center $x\in B$, with $|t-z|=D$.** By (5), $\beta<\phi+\pi/3$ and $\alpha<\phi$, so $|t-y|<1$ and $w\ne t$. Now $t,z$ are each other's only diameter neighbors; thus $|w-t|,|w-z|\le1$. Again (6) holds. Since $r\ge1-m>m$ and $|w-t|\le1$, we have $\cos\gamma\ge r/2>m/2$, hence $|\gamma|<\phi$. On the other hand $|w-y|\ge1$ implies
$$
 \cos(\gamma-\alpha)\le (r^2+m^2-1)/(2rm)\le m/2
$$
as $r\le1$ (equivalently $(r-1)(r+1-m^2)\le0$). This rules out $\gamma\ge\theta$.

Set $\omega=-\gamma$. The other option gives
$$
    \omega\ge\pi-\theta>5\pi/6-\phi,\qquad 0<\omega<\phi.
$$
Along that ray the disk about $t$ restricts $0<r\le 2\cos\omega$. The squared distance to $y$ is convex in $r$. At zero it is $m^2<1$; at the other endpoint it is bounded above by the value at $\alpha=\phi$, since $0\le\alpha+\omega<\phi+\omega<\pi$. Using complex coordinates, this latter distance is
$$
 |2\cos\omega\,e^{-i\omega}-2\cos\phi\,e^{i\phi}|
       =|e^{-2i\omega}-e^{2i\phi}|=2\sin(\phi+\omega)<1 ,
$$
since $5\pi/6<\phi+\omega<\pi$. This final contradiction proves part 1.

## 3. The upper side and the equilateral exception

**Boundary count.** Every minimum pair $y,z$ of $B$ is a polygon side when $|B|\ge3$. In fact choose unit neighbors $v_y,v_z$ respectively. The unit vectors $u_y=y-v_y$, $u_z=z-v_z$ strictly expose the two vertices of $B$. They satisfy
$$
 |u_y-u_z|\le m+D<\sqrt3
$$
by (2) and $m<1/2$, so their shorter turn is less than $2\pi/3$. On the corresponding chain of the polygon's normal fan the successive side normals lie between the two exposing directions. Thus the directed sides lie in a sector of the same width, as do their nonempty consecutive sums. An intervening vertex would then see $yz$ under an angle greater than $\pi/3$, impossible for the shortest side of a triangle. Consequently $e_m(B)\le |B|$, also for smaller sets. The graph of these edges has maximum degree at most two.

Suppose $p\ge p_0$. For an endpoint $a$ and its partner $t$, any minimum neighbor lies in the unit disk about $t$. Its ray at $a$ is therefore at angle at most $\pi/6$ to $at$, strictly less when $p>p_0$. Indeed the required cosine bound is
$$
 \frac{p+m^2}{2Dm}\ \ge\ \frac{\sqrt3}{2}
 \quad\Longleftrightarrow\quad D\ge\ell+\sqrt3m/2 ,
$$
since the other quadratic root is negative. A strict bound admits at most one minimum neighbor anywhere. This proves part 2, and $e_m(H)\le |H|$ off equality follows by summing degrees or adding the boundary count. Each inactive point has at most six minimum neighbors by angular separation. The pairs meeting $I$ number at most $6|I|-e_m(I)$, giving (1).

At equality there is no minimum pair between two endpoints. Otherwise project their two diameter partners onto the oriented line through those endpoints, with endpoint coordinates $0,m$. By the two unit cross bounds the projections are at least $(p+m^2)/(2m)$ and at most $m-(p+m^2)/(2m)$ respectively. Their separation is at least $p/m=\sqrt3\ell+m/2>D$, impossible by (2). Thus two minimum neighbors of an endpoint must occupy exactly the two extremes of its cone. They form an equilateral triangle with it and both are at unit distance from its partner, so both belong to $B$.

Let $a_i$ count endpoints with exactly $i=0,1,2$ minimum neighbors **in $B$**. Then
$$
 e_m(H)-|H|=a_2-a_0-(|B|-e_m(B)).
 \tag{7}
$$
Different endpoints counted by $a_2$ give different marked sides $yz$ of the minimum graph on $B$: otherwise the two apices of an equilateral triangle on the same side would have their respective diameter partners on the opposite rays from its midpoint at distance $\ell$ each. Their separation $2\ell>D$ is impossible. If each such side were an isolated edge, their number would be at most $|B|-e_m(B)$, since each isolated edge contributes one and no component of a graph of maximum degree two contributes negatively. Positive excess in (7) therefore forces an extension $yx$ of a marked side $yz$.

In coordinates take $y=(0,0),z=(m,0),a=(m/2,\sqrt3m/2),t=(m/2,-\ell)$ and $x=m(\cos\theta,\sin\theta)$, $0\le\theta<2\pi$. The conditions $xz,xa\ge m$ give $2\pi/3\le\theta\le5\pi/3$. The inequality $xt\le1$ gives $m^2(1-\cos\theta)+2m\ell\sin\theta\le0$, hence $\theta>\pi$. Now
$$
             xz=2m\sin(\theta/2),\qquad
             xa=2m\sin((\theta-\pi/3)/2).
$$
For $\pi<\theta\le7\pi/6$ the second is at most $2m\sin(5\pi/12)$; for $7\pi/6\le\theta<5\pi/3$ the first is at most the same number. Both exceed $m$ in these open endpoint ranges. The endpoint $\theta=5\pi/3$ is impossible: then $x=(m/2,-\sqrt3 m/2)$. A unit neighbor $v$ of $x$ would have $v-x=(c,s)$ with $\sqrt3 s\ge m+|c|$ by $vy,vz\le1$. Thus $s>1/2$ since $c^2+s^2=1$. But $vt\ge\ell-\sqrt3m/2+s>D$ since $m<1/(2\sqrt3)$ by $p_0\le1/3$ and $\ell>2/3$. This proves part 4.

## Context and checks

Cinna Davis's [angular counting argument](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/middle-distances/), [separation argument](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/middle-separation/) and [extension to shorter pairs](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/shorter-pair/) motivate the two sides at a farthest neighbor and the all-active perimeter observation. Those results concern a general diameter graph; here the unique partner is crucial. The angular proof above is given in full rather than inferred from a middle-interval estimate. The normal-fan count also appears in the strict-gap analysis of the nineteen-point matching case; unlike that analysis the argument here uses neither seven low ranks nor a finite census. The numerical bound on a length above a rich minimum is not new by itself: see [the sharp rich-distance gap theorem](../rich-planar-distance-sharp-gap-1319/theorem.md). Part 4 specifies which short configuration must occur in the active graph.

Run `python3 -B verify.py` with assertions enabled and compare to [replay.txt](replay.txt). The exact checks test the identities, order splits and edge counts on finite examples, not the full argument. No priority claim, external peer review or formal proof.
