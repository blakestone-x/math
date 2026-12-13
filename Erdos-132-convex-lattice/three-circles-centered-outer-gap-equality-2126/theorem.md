# Three concentric circles with the center selected, a minimum inner radius and a $\sqrt3$ outer gap

**Theorem.** Let $n\ge19$ distinct planar points consist of a point $O$ and points on each of three concentric circles about $O$ of positive radii $u<v<R$. Let $m$ be the minimum distance. Assume
$$
                        u=m,\qquad R-v\ge\sqrt3\,m .
$$
Then two distinct realized lengths each occur on at most $n$ unordered pairs.

This strengthens the outer-gap hypothesis in [2091](../three-circles-centered-detached-outer-unit-inner-2091/theorem.md). The center creates a whole set of extra incidences at each radius, so one cannot simply apply the [no-center result, 2115](../three-circles-centerless-detached-outer-small-inner-2115/theorem.md) to the remaining points. We use its sector estimate only. The interval $1<v<\sqrt3$ after rescaling reduces to a regular decagon; for $\sqrt3\le v\le2$ we use isolated angular clusters and retain contacts at the boundary of the gap. This is not a claim for general three-circle sets or for arbitrary planar configurations.

## 1. Setup and sector bounds

Scale to $m=1$, retaining the names $v,R$ for the scaled radii. Let $B,A,C$ denote the sites on the circles of radii $1,v,R$ respectively, with sizes $b,a,c$. In particular $n=1+a+b+c$ and $b\le6$. The diameter $D\ge R>2$ is rare: in the direction of an ordered diameter its ends are the unique extreme projections, hence on an open interval of directions; over a turn the two extreme vertices of the convex hull together change at most $2n$ times. The collinear case is immediate. Suppose that every smaller realized length has at least $n+1=a+b+c+2$ pairs.

At length $z$ let $e_X(z)$ be the own-circle count on $X$ and $Q(z)$ the $AB$ count. We have $e_X(z)\le |X|$ and $Q(z)\le2\min(a,b)$ by circle intersection. Put $g_X=|X|-e_X(1)$ and
$$
 L(w)^2=v^2+1-2v\cos w,\qquad
 \theta_t(z)=2\arcsin(z/(2t)),\qquad h_t=\sqrt{4-1/t^2}.
$$
These are the $AB$ length at minor angle $w$, the own angle at radius $t$, and the chord there subtended by two minimum steps for $t\ge1$. Angles in products with a radius are in radians. Call $[1,\sqrt3)$ the **low** range. Every low own pair uses a consecutive gap since $h_t\ge\sqrt3$; at $t>1$ this holds even at $\sqrt3$. Mixed contacts to $C$ are not low; right at $\sqrt3$ they can only be $AC$ alignments when $R-v=\sqrt3$. At one the count required is
$$
                     g_A+g_C+2\le e_B(1)+Q(1).                 \tag{1}
$$

For $1<v\le2$ we will use
$$
 R<3v,\qquad a\le12,\qquad
 c\le10,\quad c\le9\ (v\le\sqrt3),\quad c\le8\ (v\le1.59).   \tag{2}
$$
Here are details of the transfer of [2115 §1](../three-circles-centerless-detached-outer-small-inner-2115/theorem.md). Write
$$
 \lambda=2\arcsin((R+v)/(2R))<101^\circ,\qquad
 \omega=\theta_R(1).
$$
Every $CC$ chord above $R+v$ must be diametral since no other source reaches that high. If there is none, all $C$ directions fit in a $\lambda$ arc by unwrapping about one direction and using $3\lambda<360^\circ$. For $R\le6$ the sector argument of 2115 (1), using only this diameter restriction, $\lambda<101^\circ$ and $\omega>9^\circ$, gives either $c\le8$ or all but at most one direction in such an arc, in which case $c\le R\lambda+2$.

If $a+b\le3$, unit richness forces more unit pairs than vertices on $A\cup B\cup\{O\}$. This requires four points forming two unit equilateral triangles sharing a side. Their remaining pair at $\sqrt3$ stays rare unless $R-v=\sqrt3$, in which case $R<4$ and the sector bound gives $c\le8$, too small. Thus $a+b\ge4$. If $R\ge3v$, the [two-circle theorem 2041](https://github.com/blakestone-x/math/blob/88e8ace7e3494f6730f4fbb7290f12f400843f0e/Erdos-132-convex-lattice/two-concentric-circles-all-orders-2041/theorem.md) on the inner two circles with $O$ gives a rare label strictly below $2v$, still rare since only $CC$ can add pairs there. Hence $R<3v\le6$. By 2115 §1, $R\lambda<6v\arcsin(2/3)<4.38v$ since $R\lambda$ increases in $R$ at fixed $v$. This gives (2), using the circumference bound for $a$.

One $C$ gap exceeds $\theta_R(\sqrt3)$: for $c\le9$ use $R>1+\sqrt3$ and $\theta_R(\sqrt3)<37^\circ$; at $c=10$ we have $R\lambda\ge8$ so $R>4$. For $c=1$ take the whole turn. Thus the own counts through $\sqrt3$ on $A,C$ sum to at most $a+c-1$, and $g_C\ge1$.

Put $\alpha=\theta_v(1)$ and $\gamma=\arccos(v/2)$, so $L(\gamma)=1$. For $v\le1.59$ both angles exceed $36^\circ$, so $a+b\le9$ by merging directions, impossible by (2).

## 2. The range $1.59<v<\sqrt3$

Here $\gamma>30^\circ$, $\alpha>33^\circ$, and
$$
                      a+b\le11,\qquad c\ge7,\qquad b\le5 .   \tag{3}
$$
A full hexagon would leave no $A$ direction. Both $1$ and $v$ occur. We claim that **no other low label** occurs. Write $\sigma=90^\circ-\alpha/2$; then
$$
         L(\sigma)=v,\quad L(\sigma-\alpha)=v-1/v,\quad
                     L(\sigma+\alpha)=\sqrt{v^2+2}.
$$
If a further low label $y>v-1/v$ occurs, then $Q(v)+Q(y)\le2b$: both angles lie in $ (\sigma-\alpha,\sigma+\alpha)$, one fixed at $\sigma$, so at most one per sign at each $B$ pin. Pooling $v,y$, the center contributes $a$ and the own counts at most $a+c-1+b$. Hence $2(n+1)\le a+2b+a+c-1+b$, or $c+5\le b$, impossible. For $1<y\le v-1/v$ pool $1,y$ instead. The center contributes $b$, giving $Q(1)+Q(y)\ge a+c+5$. Both mixed angles are at most $\sigma-\alpha<60^\circ$, giving at most $2a$ pairs. But $a\ge c+5$ contradicts (3).

Now pool $1,v$. The own counts are at most $a+c-1+b$ and the center adds $a+b$. The two mixed angles differ by less than $60^\circ$, so
$$
                     2a\ge Q(1)+Q(v)\ge c+5,\qquad a\ge6.    \tag{4}
$$
Every unit chord on $A\cup B$ uses a consecutive gap in the merged order: an own unit step has width at most $60^\circ<2\gamma$, and a mixed unit uses the minimum mixed angle. By (1) there are at least $a+3$ such edges. Thus $b\ge3$ and at most $b-3$ merged gaps are nonunit.

**Two consecutive steps.** A merged unit word $BAB$ is impossible: its $B$ chord $2\sin\gamma$ is strictly between one and $v$, since $30^\circ<\gamma<38^\circ$. A merged unit word $BAA$, or its reverse, forces $v=\varphi=(1+\sqrt5)/2$. Indeed
$$
 1<L(\gamma+\alpha)^2
      =\tfrac32+2\cos(\alpha/2)\sin\gamma<3 .
$$
Thus $\gamma+\alpha=\sigma$ and $v/2=\sin(3\alpha/2)$, giving $v^4-3v^2+1=0$.

To see that this second pattern is necessary, otherwise every maximal $A$ run costs at least one nonunit gap, using just its own gaps and its two bounding transitions. These sets are disjoint over the runs. A run of length at least three costs two by inspecting both ends. This is impossible at $b=3,4$ by (4). At $b=5$, (3) and (4) force $a=6$, and no two $B$ sites are consecutive in the merged order: one $60^\circ$ or larger gap plus ten gaps above $30^\circ$ is too much. Thus five runs would be needed.

**The decagon.** At $v=\varphi$, $\alpha=\gamma=36^\circ$. If $b\ge4$, (4) forces ten equally spaced directions, with $B$ sites at least three steps apart (a $72^\circ$ chord on $B$ is forbidden), impossible. Thus $b=3$ and every merged gap is unit. Each step is $36^\circ$ or $60^\circ$, and with nine or ten directions the only sum giving $360^\circ$ consists of ten $36^\circ$ steps. Hence $a=7$, $c\ge8$, and $g_C=1$ by (1).

The $C$ sites are consecutive at step $\omega<18^\circ$ except for one gap. In each class modulo $36^\circ$ at most three occur, since $c\le9$ and their chain indices differ by at least three. Thus at any fixed distance at most six $AC$ pairs occur, three per angular sign. Every $C$ site sees some $A$ site at separation at least $144^\circ$, since the largest $A$ gap is at most $72^\circ$. Such a length exceeds $R+1$ since $-2v\cos144^\circ=\varphi^2>2$; only $AC$ and $CC$ can contribute. At most $6+c<n+1$ pairs occur there, so each such length is $D$. Its fixed separation puts $C$ in at most two classes modulo $36^\circ$, hence $c\le6$, impossible.

## 3. The range $v>2$

Here $\gamma$ is not used, and $\alpha=\theta_v(1)<30^\circ$. There are no $AB$ units. By (1),
$$
                         g_A+g_C\le e_B(1)-2\le4 .
$$
If a length $1<y<\sqrt3$ occurs, neither the center nor $AC,BC$ contribute, while own $A,C$ pairs at $y$ use nonunit consecutive gaps. Thus $20\le n+1\le4+3b$, forcing $b=6$. The $B$ hexagon supplies no such $y$, lowering this upper bound to $4+2b$, impossible.

Since $e_B(1)\ge2$, the $B$ rays form a subset of a hexagonal grid. Indeed $b\ge3$, each gap is $60^\circ$ or at least $120^\circ$, and there are at least two $60^\circ$ gaps. For $b=3$ this leaves $240^\circ$, and for $b\ge4$ any gaps above $60^\circ$ exhaust integral multiples of $60^\circ$ by summing to a turn. Thus $\sqrt3$ occurs on $B$. Let $Q=Q(\sqrt3)$ and let $P$ be the $AC$ count there, so $P\le\min(a,c)$. The $A,C$ own counts there use nonunit gaps. Therefore
$$
       a+c+b+4\le e_B(1)+e_B(\sqrt3)+Q+P .
$$
In particular $a+c-2\le Q+P$ and $Q>0$ (else $\max(a,c)\le2$). Hence $v\le1+\sqrt3$, so $\alpha>20^\circ$. Write $\theta$ for the $AB$ separation at $\sqrt3$, with $0\le\theta<60^\circ$ since $L(60^\circ)>\sqrt3$.

If $Q>a$, an $A$ site sees two $B$ sites, forcing $\theta=30^\circ$. Each $AB$ incidence then excludes the signed own unit step on $A$ toward $B$, because any mixed angle strictly below $30^\circ$ would give a forbidden low length above one. The exclusions are distinct by pin and sign, so $Q\le2g_A\le8$. For $b\le5$ the two $B$ counts sum to at most $b+3$ (at five each is four). Thus $Q\ge\max(a,c)+1\ge8$; but $e_B(1)\le4$ gives $Q\le4$. For $b=6$ every $A$ ray must be a midpoint of a grid gap, so there are no own $A$ units. Then $a=g_A\le4$ and $12-2\le a+c-2\le Q+P\le3a$ force $a=4$, $c\le10$ and $g_C=0$. This is impossible: $g_C=0$ requires every cyclic gap to be the minimum unit step, less than $16^\circ$ since $R>2+\sqrt3$.

Now $Q\le a$ forces $b=6$ by the same $b+3$ bound otherwise. Hence $\theta<30^\circ$ since the $B$ hexagon is full, mixed angles smaller than $\theta$ are forbidden, and equality gives $Q=2a$. Put $X=a-Q$, $Y=c-P$, both nonnegative, so $X+Y\le2$. The $P$ aligned sites on $C$ have no mutual unit edges, since their $A$ counterparts would be closer than one. Thus $g_C\ge c-2Y$, and $g_C\ge1$ since otherwise $c\le4$.

We claim $2g_A\ge a-2X$. Indeed the $Q$ sites on $A$ with a mixed $\sqrt3$ contact have directions $\pm\theta$ modulo $60^\circ$. If no two of them are at a unit, there are at most $2X$ own unit edges, giving $g_A\ge\max(0,a-2X)$. Otherwise $\{2\theta,60^\circ-2\theta\}=\{\alpha,60^\circ-\alpha\}$. Each of these $Q$ sites then has at most one own unit neighbor among them. No remaining site can have two unit neighbors among them: their separation would be $2\alpha<60^\circ$, but the only possible positive separations below $60^\circ$ are $\alpha,60^\circ-\alpha$, and $\alpha>20^\circ$. Thus $e_A(1)\le Q/2+(2X+X)/2$, summing degrees at the remaining $X$ sites and adding the crossing count at most $X$. This proves the claim. Finally
$$
          7\ge2g_A+g_C\ge a+c-2(X+Y)\ge12-4=8 ,
$$
a contradiction.

The remaining closed interval $\sqrt3\le v\le2$ is proved in [the companion argument](middle.md), completing the theorem. The [diagnostic](verify.py) checks numerical inequalities and finite angular ledgers independently of the analytic reductions. Run `python3 -IB verify.py | cmp - replay.txt` with assertions enabled. This is not a search over arbitrary Euclidean configurations.
