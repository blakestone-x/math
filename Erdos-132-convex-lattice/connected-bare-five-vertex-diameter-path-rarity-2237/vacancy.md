# Five active vertices: no cut

Use the exact notation of [2219](../connected-four-edge-backbone-with-leaves-2219/theorem.md) with the inner lists empty. Thus $k=0$, $x,z<h\le1$, $p\le hy\le1$ (not necessarily strict), $D\le\sqrt2$. The fan witnesses in 2219, fan §1 hold also at $D=\sqrt2$, since still $H+a_1>\sqrt3$ and $w<1/\sqrt3$.

Assume $\mu(1)>n$, no unit cut. Write $e$ for the number of active units among $h,y,PR,VQ$, $j$ for the number of selected junctions, $m$ for the number of selected ordinary junctions $X,Y$, $i$ for the number of isolates with no unit partner. As in [2219, vacancy](../connected-four-edge-backbone-with-leaves-2219/vacancy.md),
$$
  e+j\ge6+i,\qquad e\le4,\quad j\le5,\quad i\le3 .
$$
Let $a,b,c$ count $d$-pairs on the active sites, between active sites and isolates, and among isolates. By [1937 §§1–2](../no-unit-cut-third-rank-1937/theorem.md),
$$
 a\le6-e,\qquad b\le10+\min(5i,5+i),\qquad c\le10-j+i.
$$
The latter counts only extreme positions on each supporting arc, then uses the planar diameter bound. We also use the short-arc test in [2219, fan §4](../connected-four-edge-backbone-with-leaves-2219/fan.md) with a sharpening: if $D^2<3d^2,d>1/\sqrt2$ and all five active centers have isolate unit witnesses, every unsupported isolate has at most **three** $d$-contacts to them. Indeed the proof shows that nonconsecutive targets on the ordered short arc are at diameter distance. With four targets the first-to-third and first-to-fourth chords cannot both equal $D$ as they increase strictly.

### An automatically strict junction

We always have $d>2-D$. If both $X,Y$ are actual use (16) of 2219, vacancy. Its calculation and (15) there need only $D\le\sqrt2$, $PR,VQ\le1$. If $j\ge4$ with one ordinary junction, all three pivot junctions are present, so use either $XL$ or $YJ$ in (16). Otherwise $e\ge3$. When a terminal pivot is selected, say $J$, at least one of $QR,QV$ is one. The corresponding unit ray from $Q$ is outside the wedge $QT,QP$; the selected junction is strictly closer than one to that site by the fan comparison. Thus $d>2-D$ by the same lower estimate as in (16). Reflect for $L$. In the remaining case neither terminal pivot is selected and at most one ordinary junction is present, so $j=2,e=4$ and one of $X,Y$ is actual. The square check below gives the estimate directly.

It follows by the endpoint rule in 2219, vacancy §2, that $W$ is strictly within $d$ of every isolate. Thus for $i=0$ the crude bound for $c$ improves by at least one. If $W$ is present it cannot be an endpoint. If absent it removes the extreme nearest to that end on both incident arcs: on either arc, a single can contribute only as the extreme at the other end, by angular comparison from $W$. This count works also if a list has zero or one member: compare with the original two nominal extremes per arc and count an actual junction once across its two support lists. Hence $a+b+c\le25-e-j\le19$.

### Four active units

If $e=4$, then $\alpha=\gamma$ by strict corner monotonicity, and the equalities $h=y=PR=VQ=1$ force $p=hy=1$ by the formulas for $h$ and the corner. Thus $P,V,Q,R$ are a unit square. Put
$$
 P=(-1/2,1),\quad V=(1/2,1),\quad Q=(1/2,0),\quad R=(-1/2,0),
 \quad T=(0,\sqrt7/2).
$$
Then $x=z<.60$. Since $j\ge2$, either a terminal junction is selected or at least one ordinary junction is. In the first case $d\ge RJ$ or $QL$, both above $.83$ by the angle calculation below. In the second case $d\ge TX$ or $TY$, both above $.80$: the ordinary junctions are $(\pm(\sqrt3-1)/2,1/2)$ and their T-distances are strictly below one. In particular $d>2-D$. The intersection of the four unit disks about the square has diameter $\sqrt3-1<.74$: its four junctions are at this same offset about the square center on the two axes, and the farthest pair must be junctions by angular comparison on the arcs. Thus $a=c=0$ and $b\le18$.

### Both ordinary junctions actual

Take $i\ge1$, $e\le3$. If $m=2$ then $c\le1$ by the endpoint rule. If $e=2$ then $i=1,j=5$ and $a\le3$: otherwise $x=z=d$ would force $h=1$, $\alpha=\gamma$, and thus $y=1$ since $PR,VQ$ are equal and cannot both be unit. As $PR,VQ\le d$, the dot-product formula (1) of the main proof gives $D^2\le d^2+hy=d^2+1$. Hence $d>3/4$ by $d>2-D$ and comparison at $D=5/4$. This contradicts (13) of 2219, vacancy: $D^2/(2D^2-1)\le2-D$ up to $(1+\sqrt{17})/4$ and is below $3/4$ thereafter. Therefore $a+b+c\le3+15+1=19$.

If $e=3$, then $i\le2$. For $i=1$ already $a+b+c\le3+15+1=19$; for $i=2$ we have $j=5$ and it suffices to show $a\le1$, since then $a+b+c\le1+17+1=19$.

### The three-unit geometries

It remains to treat $e=3$ with all pivot junctions and at least one ordinary junction selected. Indeed if $m<2$ and $i\ge1,e\le3$, the only case is $m=1,j=4,e=3,i=1$. In that case $c\le5$: say $X$ selected, $Y$ missing. The endpoint rule makes $J,W$ strict; only $X,L$, at most one extreme single on each arc incident to $Y$, and the unsupported isolate can be endpoints. Use the diameter bound.

* Suppose $y=1$. Reverse if necessary to have $VQ=1$. Then $\beta=2A,\gamma=\arcsin(D/2)-A$ by the unit corner. Since $L$ is actual, as in 2219, vacancy §3, $d\ge QL\ge\cos((A+\arcsin(D/2))/2)>\cos(3\pi/16)>.83$. This includes the square endpoint. Thus the sharpened pin test applies ($3d^2>2\ge D^2$ and $d>1/\sqrt2$). If both corners are unit, $h=p<1$, with $x,z<h$, so $a\le1$. If instead $PR<1$, we have $h=1$, $PR=p$ by the isosceles trapezoid, and $\alpha>\gamma$. Thus only $x,p$ can count. If $x=p=d$ then $D^2-p^2=\Phi(\alpha,\beta)\ge p(2-1/D^2)$, impossible since $p^3+2p^2-p-1>0$ for $p>.83$. Hence $a\le1$ throughout. For $m=1$ the total is at most $1+13+5=19$.
* Suppose $y<1$. Then $h=PR=VQ=1$, $\alpha=\gamma$ and $p=y$. We have
$$
 \alpha=\arcsin(D/2)-\arcsin(p/(2D))<\pi/6 .
$$
Indeed $1=h=2D(\sin(\alpha+\beta/2)-\sin(\beta/2))$ with $\alpha+\beta/2<\pi/2$. The expression equals $\pi/6$ at $D=1$ and decreases: the derivative sign reduces on squaring positive quantities to $(D^2+1)^2(4-D^2)-D^2(4D^2-p^2)=4(1+2D^2-D^4)>0$. Thus $x=z<.518D<\max(2-D,p)\le d$, comparing at $D=1.30$, so $a\le1$.

In the latter case with $m=1$, say $X$ selected, we improve $c\le3$. Indeed at $Q$ the directions $QV,QJ,QY$ occur in that order with $\angle VQY=\pi/3$; $QY$ lies beyond $QP$ away from $V$ by the ordinary sign in 2219. Thus $\angle VQJ=\arccos(D/2)-\alpha/2>\pi/6$ and $JY<JV\le d$. By symmetry $LX<d$ as well. Among the five junctions **every** pair except possibly $XY$ is now strictly below $d$: $JX<QX\le d$ and $WX<TX\le d$, with the same lengths at the reflected end; $JL<QL\le d$, and $JW,LW<2-D$ by (15) of 2219. Hence the two halves of $K_1$ cut by $WJ$ each have diameter below $d$ by taking endpoints of the arcs and chord. All pivot junctions are strictly within $d$ of every point of $K_1$ by the same endpoint comparison. Only $X$, the two possible extreme singles toward $Y$, and the unsupported isolate can contribute. Their diameter edges cross the fixed line $WJ$ and so form a forest, giving $c\le3$. Thus $a+b+c\le1+15+3=19$ as well.
