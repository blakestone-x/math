# Two vacancies

We keep the [unselected unit lists](theorem.md). There are no cut sites. The two ordinary junctions are distinct $E$ sites.

## 1. Three-edge path

Here $E$ consists of the two junctions alone, $n=8$, $N=9$, and $\mu(D)=4$. If the third rank occurs at least nine times, at most $28-4-9-9=6$ pairs remain. It therefore suffices to show a fourth rank exists.

Otherwise every subunit length equals $d$. In particular $BP=BV=AU=AQ=d$. We have $AP=AV=PV=1$ and $BU=BQ=1$, $UQ=D$. Hence the line $AB$ bisects both $PV$ and $UQ$ orthogonally. The projections of $P,V$ from $A$ and $U,Q$ from $B$ along the respective directions to the other endpoint are positive, since the opposite distances are subunit. It follows that
\[
              d^2=D^2+1-\sqrt3D
                 =D^2+1-D\sqrt{4-D^2},
\]
impossible since $D>1$.

## 2. Two-edge path

Now $AP=BQ=AU=BU=1$ and $PU=QU=AB=D$. Put
\[
 A=(0,0),\quad B=(D,0),\quad U=(D/2,H),\qquad
 \omega=\arccos(D/2),\quad H=\sin\omega,\quad \lambda=\pi/3-\omega.
\]
Here $\pi/4<\omega<\pi/3$ as $0<p<1$. Both $P,Q$ are below $AB$ by crossing. Since $\angle UAP=\pi-2\omega$ by the cosine law, $P$ has direction $-3\lambda$ from $A$. Reflection gives
\[
 P=(\cos3\lambda,-\sin3\lambda)=(D-Dp/2,-pH),\qquad
 Q=(Dp/2,-pH).
\]
Thus $AQ=BP=p$ and $PQ=D(1-p)$.

An actual junction at $A,U$ would have to be $J=(\cos\lambda,-\sin\lambda)$, on the opposite side of $AB$ from $U$ by [2101, geometry §2](../high-deficit-forest-induced-budget-2101/geometry.md). But
\[
 JQ^2=1-p+4p\sin^2\lambda>d^2
\]
by substitution ($D=\cos\lambda+\sqrt3\sin\lambda$). This contradicts that $J$ has only the two indicated units and is inactive. Reflection excludes $B,U$. Hence the two junctions have supports $A,Q$ and $B,P$.

Consider the former junction $J$. Put $\theta=\arccos(p/2)$. Since $AQ=p$ and $Q$ has direction $-\omega$ from $A$, $J$ has direction $\theta-\omega$ by the same opposite-side test. In particular
\[
 JP^2=2-2\cos\gamma,\qquad \gamma=\theta+\pi-4\omega\in(0,\pi).
\]
We have $d^2>1/2$. For $p<2/5$ this follows from $PQ^2=(1+p)(1-p)^2>63/125$. For $p\ge2/5$ it follows from $JP\le d$, since
\[
 \gamma'=\frac2{\sqrt{(1+p)(3-p)}}-\frac1{\sqrt{4-p^2}}>0,
 \qquad \cos\gamma\big|_{p=2/5}=\frac{41+6\sqrt{546}}{250}<\frac34.
\]
Consequently $p<1/2$. We also have
\[
                JB^2=JU^2=2-2\cos(2\omega-\theta)<1/2.
\]
The first equality follows from $U-B=-Q/p$ and $2J\cdot Q=p^2$. For the bound, $0<2\omega-\theta\le\pi/6$ because its derivative is nonpositive for $0\le p\le1/2$. Thus the only potential active $d$-target of $J$ is $P$, with the reflected conclusion for the other junction. Within the active set the only possible $d$-pair is $PQ$ since $AQ=BP=p<1/2$.

Every remaining site is a single $Y=(x,y)$ supported by $U$. It has $YA,YB<1$, so $D-1<x<1$ and $|x-D/2|<D/2$. Since $UY=1$, this gives $y<0$ (the upper root has $y>2H>1$). If $x\le D/2$ then
\[
 YQ\le YP,\qquad YB^2-YP^2=p\bigl[D(D-x)-2Hy-p\bigr]>0
\]
using $D^2/2-p=(1-p)/2>0$. Reflect for $x>D/2$. Thus $P,Q$ are strictly closer than the farther of $A,B$ and cannot be at $d$. At most one such single has $YA=d$ and at most one has $YB=d$: all the rays $UY$ are strictly inside the angle $AUB$ and the cosine law fixes the ray from the indicated side.

The active pairs, the junctions to active sites and the singles to active sites therefore give at most $1+2+2$ pairs at $d$. Within $E$ there are at most $e$ by the planar diameter bound, proving $\mu(d)\le5+e=n$. $\square$
