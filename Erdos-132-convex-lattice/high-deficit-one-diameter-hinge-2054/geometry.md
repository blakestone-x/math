# Two coupled clipped arcs

This appendix supplies the geometry for [the one-hinge theorem](theorem.md), using its notation. Reflection means reversing the cyclic order and applying
\[
 (P,Q,U,V,T,T',R,R')\longmapsto(V,U,Q,P,R',R,T',T).
\]
The names of the arms swap. Every strict comparison below includes the boundary $\delta=p$.

## 1. Orientation and junctions

Take
\[
 Q=(0,0),\quad U=(D,0),\quad
 P=D(1-\cos\alpha,\sin\alpha),\quad
 V=D(\cos\beta,\sin\beta).
\]
Both $P,V$ are above $QU$ by strict active order. Write
\[
 x=PQ=2D\sin(\alpha/2),\quad y=UV=2D\sin(\beta/2),
 \quad \omega=\arccos(D/2)<\pi/3.
\]
Here $0<x,y<d$ and $0<\alpha,\beta<\pi/3$. The direction of $QP$ relative to $QU$ is $\pi/2-\alpha/2>\pi/3$, that of $UV$ relative to $UQ$ is $\pi/2-\beta/2>\pi/3$. Write
\[
 X(\theta)=(\cos\theta,\sin\theta),\qquad
 Z(\phi)=(D-\cos\phi,\sin\phi).
\]
By the unit disks at $P,U$, all of $C_Q$ satisfies
\[
        \theta_0=\arcsin(x/2)-\alpha/2\le\theta\le\omega .
\]
Indeed $|\theta|\le\omega$ and $\sin(\theta+\alpha/2)\ge x/2$. Similarly $C_U$ has $\phi_0=\arcsin(y/2)-\beta/2\le\phi\le\omega$. Both lower bounds are positive.

The junctions are $J=J(P,Q)=X(\theta_0)$ and $J'=J(U,V)=Z(\phi_0)$. To see this put
\[
 H=(D^2-x^2/4)^{1/2},\quad A_0=(1-x^2/4)^{1/2},\quad
 t=H-A_0=p/(H+A_0).
\]
In local coordinates with origin the midpoint of $PQ$, first axis toward $Q$ and second toward $U$, we have $U=(0,H)$ and $J=(0,A_0)$ strictly inside triangle $PQU$. Its distance to $U$ is $t$. As in F1 (3), for every site $Y$ other than $P,Q,U,V$,
\[
                        YJ<YU\le1,                            \tag{G1}
\]
because $Y$ lies within one of each of $P,Q$, so its second coordinate is $\le A_0$. The extra site $V$ satisfies
\[
   VJ^2=y^2+t^2-2yt\sin((\alpha+\beta)/2)<1
\]
by $y^2\le 1-p$, $t^2<p^2/3$, $0<p<1$. Thus $J$ is strict at all centers except $P,Q$, and its disk also covers the entire set, whether it is selected or not. If selected, it is in $E$, not a cut site, has precisely those two unit partners and is not tight at a pin in $I$. Reflection gives the other junction.

In fact the two junctions cannot both be selected. By the secant estimate
\[
 0<\theta_0\le\frac{(D-1)x}{2D\sqrt{1-x^2/4}}<
      \frac{D-1}{\sqrt3}
\]
and likewise for $\phi_0$. Their horizontal separation is at least
$2-D-(\theta_0^2+\phi_0^2)/2>d$: indeed
$(2-D)^2-d^2\ge2(D-1)^2$, so $2-D-d\ge(D-1)^2$.
Selected junctions in $E$ would see one another within $d$.

Every supporting arc has positive length. At all four hinge centers this follows by strict transverse junctions. At the ordinary centers use strict convexity on the single diameter to its radial unit step. Further, $X(\beta)$ is strictly inside $C_Q$ relative to the circle: $P$ sees both $Q,V$ within one, $U$ has squared distance $(D-1)^2+y^2/D<1$, and the remaining centers other than $Q,V$ see both within one. At $V$ itself the distance is $D-1$. Reflect for $Z(\alpha)$. Thus
\[
 0<\theta_0<\beta<\omega,\qquad0<\phi_0<\alpha<\omega .
\]
Call positions strictly between $QU,QV$ (respectively $UQ,UP$) **central**. On $C_Q$ the only ordinary wing is beyond $QV$ toward $QR'$; on $C_U$ it is beyond $UP$ toward $UT$. Radial steps $X(0),Z(0)$ are not required to be feasible; they can still be used for strict comparison in a disk containing the corresponding diameter. On $C_P$ all rays point strictly from $PU$ toward $PT'$ by clipping by $Q$ and the matching restriction keeping $PU$; reflect at $V$. The common support of two different centers, when present, is the ordinary or seam junction for consecutive centers, by the positive-arc cyclic order.

## 2. A strict angle inequality and the direction of the inward slots

Suppose $X=X(\theta)\in C_Q$ with $PX\le d$. Put $z=\alpha/2$. Then
\[
 \sin(\theta+z)\ge x/2+\frac{p}{2x}>
     p\sin\omega\cos z+\frac{D(2-p)}2\sin z
      =\sin(\pi-3\omega+z).
\]
The strict difference after the weak bound is
$p(1+x^2/2-2x\sin\omega\cos z)/(2x)>0$, since
\[
 (1+x^2/2)^2-4x^2\sin^2\omega\cos^2 z
       =(1-x^2)^2+p x^2(1-x^2/D^2)>0 .
\]
Both angles are in $[0,\pi/2)$, using $D<1.084$ and $z<\pi/6$. Thus $\theta>\pi-3\omega$. The ray $UX$ makes angle $\gamma\ge\omega$ with $UQ$ toward $P$, since
$\sin(\theta+\omega)\ge\sin(2\omega)=D\sin\omega$
on $[\pi-3\omega,\omega]$; equivalently
$\sin\theta\cos\omega\ge(D-\cos\theta)\sin\omega$.
It follows that
\[
                XZ(\phi)\text{ strictly decreases on }[0,\omega].
                                                                    \tag{G2}
\]
This is strict between any two distinct arguments even if $\gamma=\omega$. Reflect for the corresponding ray from $Q$.

On the angular interval in §1, $PX(\theta)$ strictly decreases. In particular a selected inactive $X$ with $XP=d$ assigned to the inward slot $Q\to P$ is classified as follows.

* If $PV\le d$, then $PX(\beta)<d$ by strict convexity on $QV$. Thus $\theta_0<\theta<\beta$. There is no second support in the open interval. As detailed in the polygon scan in the main proof there is also no cut or active assignment here.
* If $PV=1$, then
\[
 1-PX(\beta)^2=\frac{p-(D-1)x^2}{D}<p\le\delta .
\]
Hence **every** selected position on $C_Q$ other than $J$ has $\theta>\beta$, not only those assigned to this slot. Reflect on $C_U$.

Finally if $J$ is selected and $Z=Z(\phi)\in C_U\cap F$, use local coordinates $(u,v)$ of §1 with $PQ$ horizontal. As $ZJ\le d$,
\[
          p\le\delta\le1-ZJ^2=p-2tv,\qquad
          u^2=1-(H-v)^2\le x^2/4-p<x^2/4 .                     \tag{G3}
\]
Thus $v\le0$ and the ray is strictly between $UQ,UP$. When $v=0$ we have $\delta=p,\ ZJ=d$ and $Z$ is strictly inside the segment $PQ$, without any condition on the two ordinary junctions. In particular if $PV=1$ and $J$ is selected, $C_U$ contains **no** selected inactive position: $J'$ is absent, and all others would be beyond $UP$.

## 3. A third support exclusion at the outer seam

Suppose $M\in E$ is a single at the outer slot $P\to Q$, so $PM=1,\ QM=d$. Then
\[
                          MZ<d \quad(Z\in C_V\cap F).           \tag{G4}
\]
The side test of the main proof puts $M$ on the inner side of $PQ$. At $Q$,
$\angle PQM>\angle PQV$: indeed $PM=1\ge PV$ and $QM=d<D=QV$, while at fixed angle the distance to $P$ increases strictly as the ray length runs from $d$ to $D$, by $QP<d$. Thus $M$ is on the $U$ side of $QV$, as is $Z$ by clipping. At $V$ the rays to $M,Z$ are acute to $VQ$ by $QM=d,\ QZ\le1$. They are on the side opposite $P$ relative to $VQ$; $VP$ too is acute to $VQ$ as $PQ<D$. Write $g=PV\le1$. Then
\[
 \cos\angle MVP=\frac{g^2+VM^2-1}{2g\,VM}<g/2
                          <\cos\angle ZVP ,
\]
using $VM\le d$, $VZ=1$, $PZ<1$ by nonadjacency. Thus $VZ$ lies strictly between $VQ$ and $VM$. The radial unit step at $V$ toward $Q$ is strictly within $d$ of $M$ by $MQ=d,\ MV\le d$. Angular improvement proves (G4). In the three-target test at $M$ this removes the **extra** mate $V$ of $Q$, not the ordinary mate $U$. Its reflection removes $P$ as extra mate of $U$ at the other outer slot.

The ordinary-arm version is F1 (8): for a single $M\in E$ at $T'\to U$ with $T'M=1,\ UM=d$, we have $MZ<d$ for every $Z\in C_Q\cap F$. The proof here uses $T'Q\le d,\ UT'\le d$, $QM\le d$, $T'Z<1$ by nonadjacency, and that $QZ$ points on the $P$ side of $QU$. None of these depends on $Q$ having only one mate; compare with the radial step at $Q$ toward $U$ even though the step itself was clipped away.

## 4. A passing pair and an inward junction

Two cases arise when $PV=1$.

**Active passing pair.** Suppose $UT=PV=1$ and $TV=d$. Then $P\to T$ and $U\to V$ are paired, each with weight zero. Every ray on $C_P$ lies beyond $PU$ away from $PT$ (where $PV$ lies between $PT$ and $PU$), so the corresponding position has distance to $T$ strictly larger than $VT=d$. Consequently the only possible selected position there is $J(T,P)$, and in particular $J$ is not selected. On the other side $\angle QUT<\omega$ by $QT<1$, and $UV$ makes angle $\pi/2-\beta/2>\omega$ with $UQ$. All $C_U$ rays are strictly between $UQ$ and $UT$: use positivity of $\phi$ and the ordinary matching bound toward $UT$ in the restriction keeping $PU$. Thus any such position has distance to $V$ strictly larger than $TV=d$, and only $J'$ is possible. In particular $U\to T'$ is unused: (G1) reflected gives $T'J'<T'Q\le d$, and the only active unit candidate $T$ at $U$ has $TT'=D$. This pays a possible ordinary $\iota=1$ at this end without using the inward zero twice.

**Inward ordinary junction.** Suppose $X=J(Q,R)\in E$ supplies $Q\to P$, so $PX=d$. This requires $PV=1$ by §2. Then $C_V$ has no selected position. Indeed $VX<1$ by the two supports of $X$, and
\[
 \cos\angle RVX=\frac{VR^2+VX^2-1}{2\,VR\,VX}<VR/2
                                         <\cos\angle RVP
\]
by $RX=1,\ PV=1,\ PR\le d$. At $V$, $VX,VP$ are toward the same side of $VQ$ by $\theta>\beta$, opposite $VR$. All are acute to $VQ$: use $XQ=1$, $PQ<D$ and $RQ<D$. Thus $VX$ points farther than $VP$ from $VQ$ on this side. All $C_V$ rays are on the opposite side of $VQ$ and acute to it. For any selected $Z$ there, $VZ=VP=1$ would give $XZ>XP=d$, impossible for $X\in E$.

Both ordinary slots $Q\to R,V\to R'$ are unused in this vacancy. The only other possible selected position on $C_Q$ is $J$ by strict decrease of distance to $P$; $RJ<RU\le d$, and $RX=1$. The only possible active unit at $Q$ is $R'$, whose distance to $R$ is $D$. There is no inactive position on $C_V$, and an active use via $P$ would require the paired use of the already assigned $Q\to P$ (via $R'$); the other candidate $R$ sees $R'$ at $D$. This is the empty pair of ordinary slots used in the optional extra credit of the main proof.
