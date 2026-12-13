# Two angle guards at a split diameter

Keep the notation of [the main proof](theorem.md). Directions and coordinates are reset in each calculation. In either orientation a marking pin $Y\in I$ has its marked targets and extremes in an arc of width at most $\pi/2$ of its $d$-circle, and every such target is strictly exposed. All side lengths used as $x,y$ are positive and at most $d$. The two guards do not rely on any numerical search.

## A. A marked leaf $P$ forces $PT'<1$

Suppose $P$ is marked, $PT'=1$. Use the middle test with $U$: both extremes have distance at least one to $U$. The extremes must straddle $UP$, since $UP=D$ and $U$ cannot lie in the short cap cut off by the extremes containing $P$, as in M §3. Thus one extreme lies toward $T$, the other toward $Q$. Only $T$ can be the first one: that wing of $C_U$ is strictly inside the pin's disk by the retained comparison (4) of the main proof and strictness at the radial step toward $P$. Hence $UT=1$ as well.

The other extreme $L$ is either $Q$, or has $UL=1$ and comes beyond $Q$ from $P$ in hull order. Indeed the central interval of $C_U$ is strict by the two radial steps, so in the latter case it is an exposed position to the right of $Q$ or the active $R$. Exposed positions there insert in the gap $QR$ by unit crossings with disjoint diameters and the wing side (the only other possible gaps incident to the mate block are $TP$ and $PQ$). We have $TL\le d$: use $TQ,TR\le d$ or, for an inactive site, the nonadjacency of $T,U$ as active supports.

Choose coordinates from the full left jump:
\[
       T=(-x/2,0),\quad P=(x/2,0),\quad
       T'=(y/2,H),\quad U=(-y/2,H),\qquad
       H^2=1-(x-y)^2/4,\qquad xy=p .
\]
These follow by subtracting squared distances to the two bottom sites and reflecting if necessary. The pin is $Y=(0,B)$ with $B=\sqrt{d^2-x^2/4}$, since $H+B>1$ rules out the lower solution. Measure angles at $Y$ from the **downward** vertical toward the right. The rays to $T,P$ have angles $-\alpha,\alpha$ for $\alpha=\arcsin(x/(2d))$. The ray to $L$ has angle $t>\alpha$ since $P$ is intermediate on the short arc from $T$ to $L$. And $t+\alpha\le\pi/3$ by $TL\le d$.

If $L=Q$, the distances $UP=UL$ imply $Y-U$ is in the bisector direction of $YP,YL$. If $L\ne Q$, use $UT=UL$ instead and the bisector of $YT,YL$. Indeed either perpendicular bisector of the corresponding chord passes through $Y,U$; the indicated ray, not its reverse, has the required positive horizontal component $y/2$. Thus the angle of $Y-U$ is respectively $(t+\alpha)/2$ or $(t-\alpha)/2$. Both are positive and $\le\pi/6$, giving $H-B\ge\sqrt3\,y/2$.

In either case $Q_x\le L_x=d\sin t$. For $Q\ne L$, the vertex $Q$ lies on the other side of $PL$ from $T$ by the strict hull order, hence in the short circular cap of $PL$ in the pin's disk. The cap is the convex hull of the associated short arc, whose horizontal coordinate is increasing for angles from $\alpha$ to $t$.

But $UQ=D,\ T'Q\le d$ imply
\[
 Q_x\ge\frac{p+\delta}{2y}
     =\frac{(H-B)(H+B)+xy/2+y^2/4}{2y}
     >\frac{\sqrt3}{2}B+\frac{x}{4}
     =d\sin(\pi/3+\alpha)\ge d\sin t .
\]
Here $\alpha<\pi/6$, and the strict inequality uses $H>B$. This contradiction proves Guard A.

## B. The extra mate cannot be an extreme in the two-leg marked-junction test

Suppose $T'P=UT=d$, and $K_0=J(T',U)$ is marked. One extreme is $T$, the unique mate of $T'$, and the other must be $P$ or $Q$ by the middle test with $U$. We prove $Q$ impossible. Set
\[
      T'=(-x/2,0),\quad U=(x/2,0),\quad
      T=(y/2,H),\quad P=(-y/2,H),\quad
      H^2=d^2-(x-y)^2/4,\quad xy=p+\delta .
\]
Again the equal legs and equal diagonals give these coordinates. Here $K_0=(0,A)$ for $A=\sqrt{1-x^2/4}$, with $A>H$ since $A^2-H^2=(\delta-p)/2+y^2/4>0$. This is the upper junction since it inserts in the $TP$ gap.

Write $Q=P-(w,u)$. We have $w>0$ since $UQ=UP$ and $T'Q<T'P$ by the active scan; then $u>0$ by $UQ=UP$ and $Q_y>0$ by the active order above $T'U$. We show
\[
                 (x/2-Y_x)w > Y_y u .                          \tag{A}
\]
This suffices because $YQ^2-YP^2=2(U-Y)\cdot(Q-P)$, so $YQ<YP\le d$.

Since $YT=YK_0=d$ and $YP\le d$, we have $Y_x\le0$. Also $Y_y<A$ by $YT',YU\le d$. Thus
\[
                    Y=(-d\sin\psi,A-d\cos\psi),\qquad
                    0\le\psi<\pi/2 .
\]
Subtract $YK_0^2$ from $YT^2$ to obtain
\[
 d y\sin\psi-2d(A-H)\cos\psi + y^2/4+(A-H)^2=0 .
\]
Consequently
\[
   \tan\psi< 2(A-H)/y \le (x+y/2)/(A+H) \le \sqrt3/2
\]
by $\delta-p\le xy$, $A,H\ge\sqrt3\,d/2$. Set $a=x/d,\ b=y/d$, both in $(0,1]$. Separating the two terms in
$Y_y=(A-d)+d(1-\cos\psi)$ and $x/2-Y_x=x/2+d\sin\psi$ gives
\[
 \frac{Y_y}{x/2-Y_x}
   \le\max\left\{\frac{2(A-d)}x,\ \tan(\psi/2)\right\}
   \le\max\{G(a,b),1/2\},\quad
 G(a,b)=\frac{2(\sqrt{1+ab-a^2/4}-1)}a ,
                                                               \tag{B}
\]
since $\delta\le xy$, and $\psi<\pi/4$; the zero sine case follows directly. The function $G$ increases with $b$ and decreases with $a$ by the secant-slope inequality for the concave square root of the positive concave radicand, starting at $a=0$.

For the other factor let $\phi_T,\phi_P,\phi_Q$ be angles at $U$ from the **upward** vertical measured toward the left. These are increasing in $(-\pi/2,\pi/2)$, and
\[
 \phi_T=\arctan((x-y)/(2H)),\quad
 \phi_P=\arctan((x+y)/(2H)),\quad
 \phi_Q-\phi_T\le\arccos(D/(2d))=:\xi\le\pi/3
\]
by $TQ\le d$, $UT=d$, $UQ=D$. The chord $PQ$ on the circle about $U$ gives
\[
 \frac uw=\tan\left(\frac{\phi_P+\phi_Q}2\right),\qquad
 \frac{\phi_P+\phi_Q}2
 \le \arctan\!\frac{a}{\sqrt{4-(a-b)^2}}+\xi/2 .                \tag{C}
\]
For the latter use $\phi_P+\phi_T\le2\arctan(x/(2H))$: at fixed $x,H$ the sum of the two arctangents is nonincreasing in $y\ge0$ by direct differentiation, also when $x-y<0$. The right side of (C) is at most $\pi/3$. In particular the half in (B) always gives product strictly below one.

For $G$ it remains to compare simple scalar ranges:

* If $a\le .72$, then $G(a,b)\le G(a,1)\le1-a/3$, since
  \[
  (1+a/2-a^2/6)^2-(1+a-a^2/4)=a^2(1-a)/6+a^4/36\ge0 .
  \]
  From (C), $u/w\le\sqrt3(1+a)/(3-a)$, using $a/\sqrt3$ and $1/\sqrt3$ as tangent bounds. The product is at most $(1+a)/\sqrt3<1$.
* For $a>.72,\ b\le.72$ use $G(.72,.72)<.5$ and $u/w\le\sqrt3$.
* For both $a,b>.72$ we have $G(a,b)\le G(.72,1)<.73$. The first tangent in (C) is at most $1/\sqrt{4-.28^2}<.51$, and $\tan(\xi/2)<.5$ since $D/d=\sqrt{1+ab}>1.2$. Thus $u/w<1.01/(1-.51\cdot.5)<1.36$, and $.73\cdot1.36<1$.

This proves (A) uniformly, including the case $\delta=p$. Guard B follows.
