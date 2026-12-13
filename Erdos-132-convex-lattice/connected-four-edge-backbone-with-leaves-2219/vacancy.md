# Without unit cuts

Keep [the theorem's notation](theorem.md) and [fan estimates](fan.md). All distances within $F$ are now at most $d$. Let $e$ count active units and $j$ the number of selected junctions. Richness gives
$$
 e+j\ge 6+k+i,\qquad e\le4,\qquad j\le5 .                 \tag{11}
$$
Indeed $\mu(1)=e+|F|-i+j$ and $n=5+k+|F|$. Thus $k+i\le3$ and $j\ge3$.

We count $d$-pairs in three classes: active-active ($a$), mixed ($b$), and within $F$ ($c$). By [1937 §1](../no-unit-cut-third-rank-1937/theorem.md) every active pin has at most two active targets at $d$, and at most two unit-supported isolates at $d$. Indeed at an intermediate target in angular order, its diameter or unit witness, respectively, would be even farther from an extreme target. Thus $a\le5+k$ and at most ten mixed pairs join core pins to supported isolates. We bound inner leaves by fan §1.

## 1. Selected loads

Suppose first some load is selected. By fan §3, each unsupported isolate has at most two core partners at $d$, and every pivot junction, including a virtual one, is strictly within $d$ of every isolate.

Write $m$ for the number of selected ordinary junctions $X,Y$. We claim
$$
 c\le
 \begin{cases}
 1 &m=2,\\
 3-m+i &m<2 .
 \end{cases}                                               \tag{12}
$$
To see this, for a fixed point of $K_1$ the greatest distance on any one boundary arc is attained only at an end: every point in $K_1$ is in the open semicircle from the center towards a diameter mate, and the center is not in $K_1$. A farthest point of the whole region must be on the boundary. If $m=2$, all five junctions are within $d$ of every actual isolate, strictly for the pivots. Thus any $d$-pair in $F$ has both ends ordinary.

If $m<2$, count candidate endpoints in $F$. An arc with both ends selected or known within $d$ of every isolate contributes no interior site to a $d$-pair. On an arc with just one missing ordinary end only the closest single in order to that missing end can contribute: use intermediate comparison between that single and the good end. Each missing ordinary end is incident to two arcs and no arc has two ordinary ends. Thus at most $m+2(2-m)+i$ sites can contribute. Moreover the chord $WJ$ divides $K_1$ into two parts of diameter strictly below $d$. Indeed each part has at most one ordinary junction, and by fan §3 every pivot junction is strictly within $d$ of *every point of* $K_1$ (use the unit-lens interpolation there). Farthest pairs can use only arc or chord ends by the preceding angular comparison and convexity. Hence all $d$-edges go across the line $WJ$. They are diameters of $F$ if present. Their endpoints are strictly exposed, and disjoint edges cross. On the two sides of the line list the endpoints in forward cyclic order; the edges increase coordinatewise, so each after the first introduces at least one new endpoint. This gives (12).

A general active comparison used below is
$$
 x=z=d\ \Longrightarrow\ h=1,\qquad
 d=\frac{1}{2\cos((\alpha+\beta)/2)}
     \le\frac{D^2}{2D^2-1}=1-\frac{p}{1+2p}.               \tag{13}
$$
This follows from $h>x,z$ and the formula in §1 of the main proof. It is impossible in the present branch: it gives $\delta\ge1-d>p/3$ while fan §3 gives $\delta<.155p$.

If **all** loads are selected, then
$$
 \begin{aligned}
 a&\le 1+(4-e)+\mathbf1_{\{k_Q>0\}}+\mathbf1_{\{k_R>0\}}
   +\mathbf1_{\{k_Q\ge2\}}+2\mathbf1_{\{k_T\ge2\}}+\mathbf1_{\{k_R\ge2\}}
     \le 5-e+k,\\
 b&\le10+2i+k .
 \end{aligned}                                             \tag{14}
$$
Here $x,z$ cost at most one by (13), and no shorter same-fan chord costs anything by selection or strict shortening. Missing positions of (1) in the main proof cost at most one each. At $h=1$ only the immediate neighbors of the maximum in the terminal matrix can be at $d$, one per loaded terminal. With a unit corner only the immediate neighbors of $(1,1)$ in that matrix can count. An index with just one inner leaf cannot contribute, by the selected transfer of fan §2 holding the opposite index fixed at one. Each pivot with at least two inner leaves therefore costs at most one per incident matrix. This proves (14). If $m=2$, (11) gives $e\ge1+k+i$, hence $a+b+c\le15+k+i\le18$. If $m<2$, $j\le m+3$ gives $e\ge3+k+i-m$ and $k+i\le1+m\le2$, so (12) and (14) give $a+b+c\le15+k+2i\le18$.

If some other load is **unselected**, (11) forces $k=2,i=0,e=j=4$: two occupied pivots each with one inner leaf, and the missing junction is at the unselected load. Both ordinary junctions are present. Hence $b\le10+1+2=13$ and $c\le1$. For $a$ count at most one of $x,z$, one possible pair per loaded terminal in the $h=1$ matrix, and at most one shorter chord when $T$ is loaded: its two subchords have angular spans summing to $2A$, so the shorter is at most $2D\sin(A/2)=1/(2\cos(A/2))<d$ by fan §3. At most two immediate corner neighbors can count from the unselected load; the other index contributions are excluded by fan §2. Thus $a\le1+2+2=5$ and the total is at most 19.

## 2. Ordinary endpoints when the loaded junction is missing

For the rest of the proof **no load is selected**. We first record geometric comparisons, not assuming $p\le\delta$ or its converse.

For neighboring pivots on the path,
$$
                         JW,LW<2-D .                        \tag{15}
$$
Here we use the computation for diameter neighbors in [2170 §3, pairs of junctions](../irregular-five-diameter-cycle-rarity-2170/theorem.md), not its cycle assumption. For $J,W$ let $u=\sin(\alpha/2)$, $v=\sin(\beta/2)$ and let $w_J,w_W$ be the offsets at the two pivots. They point along the interior bisectors on the same side of $QT$, so
$$
 JW^2=1-p+2w_Jw_W\cos((\alpha+\beta)/2)
$$
by expansion and $2Dw_J\cos(\alpha/2)=p+w_J^2$, and likewise for $W$. The sole corner input is $uv\ge p/(8D^2)$ since $PR\le1$. As $u,v\le1/(2D)$,
$$
 \sigma(u^2+v^2)/(uv)\le\sigma(2/p+1)=2/(D+1)+\sigma<\sqrt3 .
$$
Also $\cos(\alpha/2)-\sigma/w_J=\sigma u^2/(\cos(\alpha/2)+\sqrt{1-D^2u^2})\le\sigma u^2/\sqrt3$, and analogously for $W$. Subtracting products gives $\cos((\alpha+\beta)/2)<\sigma^2/(w_Jw_W)$, proving (15) by $1-p+2\sigma^2=(2-D)^2$. Reflect for $L,W$.

We have the strict comparisons
$$
                     2-D<JY<XY,\qquad 2-D<LX<XY .             \tag{16}
$$
At $P$, the ray $PX$ is on the $T$ side of $PQ$, and $Y$ is on the opposite side. Indeed for the facing diameters $PQ,RV$ the ordinary unit intersection at $P,R$ lies on the side of $PQ$ opposite $R$, while the one at $Q,V$ lies opposite $V$. This is the signed-ray calculation at the start of [2101, geometry §2](../high-deficit-forest-induced-budget-2101/geometry.md): the unit step from $P$ towards $Q$ is strictly within one of $R$ by convexity since $PR,QR\le1$ and $P\ne Q$. If $PR$ makes angle $\lambda>0$ on the $R$ side of $PQ$, a unit ray in that sector has cosine with $PR$ at least $\cos\lambda>PR/2$; one farther on that side within the permitted angle $\arccos(D/2)$ has cosine at least $D/2>PR/2$. Neither gives distance one from $R$. Apply the same argument from $Q$ with $V$. The argument is geometric, not requiring actual selection.

The ray $PJ$ is between $PQ,PX$: it is between $PQ,PT$ inside triangle $PQT$; $PX$ is between $PQ,PT$ since its deviation from $PQ$ is at most $\arccos(D/2)<\pi/3<\angle QPT$; and $TX<1=TJ$ places $PX$ closer to $PT$ than $PJ$. With $PX=PJ=1$ this gives $JY<XY$. At $Q$, the ray $QY$ is exterior to the wedge $QT,QP$ on the $QP$ side. Therefore $\angle JQY>\alpha/2$. For offset $w=w_J$,
$$
 JY^2>1-2w\cos(\alpha/2)+w^2
   =1-p/D+\sigma w^2/D>(2-D)^2
$$
since $w>\sigma$. Reflect to prove the other half. The same lower comparison applies at any pivot to a unit ray strictly outside its wedge of mates. For instance, if $y=1$ and $L$ is actual, then $QL>2-D$ and $QL<y=1$ by fan §1. Thus $d>2-D$ also in that case, and by reflection if $y=1$ and $J$ is actual.

**Endpoint rule.** Suppose $d>2-D$. Then $W$ is strictly within $d$ of every isolate. If $X$ is actual, $J$ is too, and if $Y$ is actual, so is $L$. The pivot junction under test need not be selected.

For $W$ use $WZ<TZ$ for $Z\in F$ by (3), except that if $TZ=1$ use the $T$ arc with ends $J,L$ and (15). For $J$ similarly only $QZ=1$ needs testing. Such $Z$ lies on the $Q$ arc $WY$. At $P$ measure directions from $PQ$ positively towards $PT$. If the direction of $Z$ is at most that of $J$, then $JZ<XZ\le d$ by the ray order above, since $X$ is actual and $QX<1$. For the remaining part of the arc, its bounding points are $W$ if applicable, or crossings of the ray $PJ$; $Y$ lies strictly on the other side. At any crossing $Z_*$ one has $PZ_*\le1$ and $PZ_*>\sigma$ by strict triangle inequality with $PQ=D,QZ_*=1$. Hence $JZ_*=1-PZ_*<2-D$. Also $JW<2-D$. The maximum on each subarc occurs at an end by angular comparison at $Q$. This proves the rule; reflect for $L$.

If both ordinary junctions are selected then $d\ge XY>2-D$ by (16), so all pivot junctions are strictly within $d$ of all isolates. As in (12) this gives $c\le1$. If just one ordinary is selected, say $X$, and $d>2-D$, $i=0$, then $c\le5$. With $J,W$ strict, at most $X$ and possibly $L$ itself are selected junction endpoints of $d$-pairs. A missing $Y$ and, if absent, $L$ each allow at most two further singles, one per adjoining arc towards that end. On an arc with two such missing ends count at most the two extreme singles, since an intermediate one cannot realize a diameter of $F$. Thus at most $1+1+2=4$ endpoints if $L$ is selected, or $1+2+2=5$ otherwise. Use the planar diameter bound on these endpoints as in [1937 §2](../no-unit-cut-third-rank-1937/theorem.md).

## 3. Finishing with no selected load

Since $j\le4$, (11) gives $k+i\le2$. If $k=2$ then $i=0$, $e=j=4$ and both leaves are on one pivot. If $k=1$ then $j=4$ or $j=3$, and the latter forces $e=4,i=0$. In all cases the mixed cost excluding unsupported pins is at most $10+2=12$ by fan §1.

For $i=0$ with both ordinary junctions actual we have $c\le1$ and need $a\le6$. This is automatic if $k=1$. If $k=2$ and the loaded pivot is $Q$ or $R$, it has four diameter partners and its other two active distances are unit by $e=4$; the remaining six active sites have $d$-degree at most two. If the loaded pivot is $T$, its possible $d$-neighbors are $P,V$. In this case $PR,VQ<1$ because both corners shifted, so (2) gives $d^2\ge p$ as $h=y=1$. We also have $d>2-D$, whence $d>3/4$ (compare at $D=5/4$). Now (13) is impossible: for $D\le(1+\sqrt{17})/4$ the bound $D^2/(2D^2-1)$ is at most $2-D$, by factoring $(D-1)(-2D^2+D+2)$; above that threshold it is below $3/4$. Thus $T$ has $d$-degree at most one and the degree sum is at most 13, giving $a\le6$. The desired total follows.

There remain exactly the following possibilities:
$$
 k=1,\quad e=4,\qquad
 (j,m,i)=(4,2,1)\quad\text{or}\quad(3,1,0).               \tag{17}
$$
In both, $y=h=C_1=C_2=1$. At least one of $J,L$ is actual (only one pivot junction is missing), so $d>2-D$ by §2. Therefore $c\le1$ in the first row and $c\le5$ in the second. We show $a\le2$ and $D^2<3d^2,\ d>1/\sqrt2$. In the first row every core center has an isolate unit witness: all but one of the five junctions are actual. Hence the unsupported pin costs at most four by fan §4, and it has no inner-leaf contact.

### Terminal load

By reversal assume the only inner leaf $B$ is at $Q$. Then $L$ is actual. Write $B_0=\arcsin(D/2)$; we have $\beta=2A$ and $\gamma=B_0-A$ since $\Phi(\gamma,2A)=p$ is equivalent to $\sin(\gamma+A)=D/2$, with $\gamma+A\le3A<\pi/2$. The same holds for the inner angle $\angle TQB$ since $BR=1$. Thus $x>z$.

In fact $PR=BV=p$. For $PR$, the quadrilateral $P,V,Q,R$ has consecutive unit sides $PV,VQ,QR$ and equal diagonals $PQ=VR=D$. The base angles at $V,Q$ coincide by congruence, so $PR$ is parallel to $VQ$ and the isosceles trapezoid has $D^2=1+PR\cdot VQ$ (project the legs onto the bases). Likewise $B,R,Q,V$ in cyclic order has three consecutive unit sides and equal diagonals, giving $BV=p$. Thus the only active candidates are $x,p,p$: the shorter chords of the loaded terminal fan are below $x\le d$, and $z<x$.

By (4) at $R$,
$$
 1>QL\ge\cos((\beta+\gamma)/2)
    =\cos((A+B_0)/2)>\cos(3\pi/16)>.83 .
$$
Indeed complete the square in the offset, and $A+B_0$ increases on $1<D<\sqrt2$ since $1/\sqrt{4-D^2}>1/(D\sqrt{4D^2-1})$. At $\sqrt2$ one has $A<\pi/8$. The last rational comparison follows by squaring with $\cos^2(3\pi/16)=(2+\sqrt{2-\sqrt2})/4$. Hence $d>.83$, sufficient for both pin inequalities since $D^2<2$. If all three candidates count, then $x=p=d$ and
$$
 D^2-p^2=\Phi(\alpha,\beta)\ge 2p\cos(2A)=p(2-1/D^2).
$$
This implies $p^3+2p^2-p-1\le0$, impossible since this polynomial is positive at $.83$ and increasing thereafter. Thus $a\le2$.

### Middle load

Now the only inner leaf $B$ is at $T$, with $PB=VB=1$. As above $PR,VQ<1$, $d^2\ge p$, $d>2-D$, so $d>3/4$ and $D^2=1+p\le1+d^2<3d^2$. In the main coordinates reflect if necessary so $B=De^{iu}$ with $0<u\le\beta/2$. We have
$$
 VQ^2-BR^2=2(V+R)\cdot(B-Q)>0.
$$
For the identity use $VB=QR=1$ and $|Q|=|B|$. For the sign,
$$
 \arg(V+R)=\beta-\arctan\left(\frac{\sin\gamma}{2-\cos\gamma}\right)
 \ge\beta-\pi/6>u/2
$$
since $2e^{i\beta}-e^{i(\beta+\gamma)}$ is on the circle of radius one about $2e^{i\beta}$, and $3\beta/4=3A/2>\pi/6$ by $1/(2\sqrt2)>\pi/9$. The argument is at most $\beta<\pi$, while $\arg(B-Q)=\pi/2+u/2$. Thus $QB\le BR<VQ\le d$.

If $u<\beta/2$, then $\Phi(\alpha,u)=\Phi(\gamma,\beta-u)=p$ forces $\alpha>\gamma$, so $x>z$ and $PR<VQ$. Only $x,VQ$ can count. At equality $x=z$, and (13) is excluded as in the $k=2$ case because $d>3/4$ and $d>2-D$. Again $a\le2$.

This completes (17): the totals are at most $2+12+4+1=19$ and $2+12+5=19$ respectively. In all branches $\mu(d)\le19\le n$.
