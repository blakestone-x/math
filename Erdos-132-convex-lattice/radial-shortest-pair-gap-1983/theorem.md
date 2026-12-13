# An exact radial order for shortest pairs near the top gap

Let $S$ be $n\ge5$ distinct planar points, with largest and
second-largest distinct distances $D>1$ and one, and shortest
distance $m$. Write $N$ for the number of unordered unit pairs
and let $p=D^2-1$. Let $H$ consist of the sites incident to a
diameter or a unit pair, and put $i=n-|H|$.

**Theorem.** Suppose
\[
            m\le \tfrac14,\qquad p^2/m^2+p+m^2\le1.             \tag{1}
\]
If $N>n$, every shortest pair inside $H$ is consecutive in the
radial order about the center of a smallest enclosing circle of
$S$. In particular there are at most $|H|$ such pairs. If $i=0$,
two different distances each occur on at most $n$ unordered pairs:
the diameter and either the unit or the shortest distance.

The condition in (1) is explicit and includes equality. In
particular it holds eventually if $m\to0$ and $p/m\le c$ for
any fixed $c<1$. This is an exact order statement, not an
estimate up to an additive error in the number of shortest
pairs. It does not control all pairs incident to the $i$ omitted
sites. No claim of an optimal cutoff is made.

## 1. A short-diameter obstruction at equality

We show that $D\le\sqrt5/2$ and $N>n$ exclude an equilateral
triangle of side $D$. If $ABC$ is such a
triangle, every other diameter has an endpoint on it: otherwise
it would cross all three sides, impossible. This uses strict
exposure of diameter endpoints by their mates' diameter disks
and crossing of disjoint diameters by strict diagonal sum.
Likewise no unit pair of non-diameter endpoints can exist.
Indeed both unit disks about such a pair contain $S$; with
centers $(\pm1/2,0)$, any two other sites on the same closed side
of the line have distance below one. Their abscissas are strictly
between those of the centers, and after reflection with
$y_1\ge y_2\ge0$ their squared distance is strictly below
$(|x_1|+1/2)^2+y_1^2\le1$. A line cannot strictly separate the
ends of all three sides.

Each additional diameter endpoint is a leaf on one of the three
open arcs: for instance, a diameter mate of $A$ other than $B,C$
lies on the open $60^\circ$ arc from $B$ to $C$ centered at $A$,
by the two diameter constraints. Such a mate cannot be a diameter
mate of either $B$ or $C$, and has no other possible mates. Nor
can it be a unit neighbor of a non-diameter endpoint. All rays at
$A$ lie in an open semicircle toward any diameter mate, by the
diameter disk inequality. Thus an interior point of that arc is
strictly closer to any fixed site other than $A$ than the farther
of the two extremes, by strict angular comparison.

Write $u$ for the number of leaves, $a=3+u$ for the total number
of diameter endpoints, and $e$ for the unit pairs among them.
The active mark bound of the
[matching proof, §2](../diameter-matching-support-budget-1964/theorem.md)
gives $e\le3$: the diameter graph has a cycle, and the pruned
core there is precisely the triangle since all the other mates
are fan intermediates. In detail, there is no simultaneous step
by §3 there, and the active mark bound is $e\le h-\beta$ with
$h=3$, $\beta=0$.

All remaining unit pairs go to triangle vertices. There are
at most $n-a+3$ of them: no site can have all three contacts
as the circumradius is $D/\sqrt3<1$, and each pair of triangle
vertices admits at most one double in the third vertex's closed
unit disk. Indeed only the circle intersection on the side of
the third vertex is possible, since the other is at distance
$\sqrt3D/2+\sqrt{1-D^2/4}>1$ from it. Consequently $N>n$ requires
$e>u$ and $u\le2$.

Set $x=1/D$ and $\theta=2\arcsin(x/2)$, so
$45^\circ<\theta<60^\circ$. With no leaves there is no active
unit pair, and with one leaf there is at most one. Two leaves
on the same arc allow at most two: in the ordered list of four
angles including the arc ends, equality at difference $\theta$
cannot have two successive steps sharing the middle angle since
$2\theta>60^\circ$. For two leaves at different pivots $A,B$,
use coordinates in units of $D$, with those pivots at $(0,0)$
and $(1,0)$ and $C$ above them. To have $e=3$, each leaf must
give a unit pair with a triangle vertex and the leaves must be
a unit pair. Thus the leaves are
\[
 (\cos\alpha,\sin\alpha),\quad(1-\cos\beta,\sin\beta),
 \qquad \alpha,\beta\in\{\theta,60^\circ-\theta\}.
\]
Their distance cannot be $x$. For both angles $\theta$ it is
$1-x^2<x$. For both $\delta=60^\circ-\theta$ it is
$2\cos\delta-1>x$, since $4\sin(\delta/2)<\sqrt3$ and
$x=\cos(\delta/2)-\sqrt3\sin(\delta/2)$. For unequal angles
its square minus $x^2$ is $2-2\cos(60^\circ-\theta)>0$.
This excludes the triangle.

## 2. A radial determinant estimate

Take the center of the smallest enclosing circle as origin
and write $R$ for its radius. We have $D/2\le R\le D/\sqrt3$:
the center is in the convex hull of the sites on the circle
(otherwise moving it slightly toward them reduces the radius).
It lies on a segment or in a triangle of these sites; an
antipodal pair or a consecutive central angle in $[120^\circ,180^\circ]$
gives the upper bound. By (1), $p\le m$ and
\[
      \tfrac12<R\le\sqrt{5/12}<\tfrac23,\qquad
      1-R\le |X|\le R\quad(X\in H).
\]
The last lower bound follows using a partner at distance at least
one.

Put
\[
              x=\max(0,(p-m^2)/(2m)),\qquad A_0=\sqrt{1-x^2}.
\]
Then $A_0\ge3R/2$: for $x>0$,
$4A_0^2-3D^2=1-p^2/m^2-p-m^2\ge0$; for $x=0$ the
inequality is strict.

Consider two sites $X,Y\in H$ with $r=|X|\le |Y|=s$, displacement
length $b=|Y-X|$, and direction $e=(Y-X)/b$. Take a partner $Z$
of $X$ at length $\ell\in\{1,D\}$ and put $v=(X-Z)/\ell$.
The inequality $|Y-Z|\le D$ implies
\[
        v\cdot e\le (D^2-\ell^2-b^2)/(2\ell b)\le x,
\]
using $b\ge m$ for $\ell=1$, and negativity for $\ell=D$.
Write $t=X\cdot e$, $z=|X-te|$. We claim that whenever the
smaller angle $\beta$ of the two position vectors satisfies
\[
                    0\le\beta<\pi,\qquad
             \sin(\beta/2)\le m/[2(1-R)],                     \tag{2}
\]
we have
\[
               z\ge R/2,\qquad rs\sin\beta=bz\ge mR/2.         \tag{3}
\]

If $t<0$, then $t/r\ge-\sin(\beta/2)$: the scalar product of
$e$ with $X/r+Y/s$ is nonnegative, since its numerator is
$(s-r)(1+\cos\beta)$. Hence
\[
 z\ge r\cos(\beta/2)\ge \sqrt{(1-R)^2-m^2/4}>R/2 .
\]
Indeed $4-8R+3R^2-m^2\ge83/16-8\sqrt{5/12}>0$.
If $0\le t<rx$, then $z>rA_0\ge(1-R)3R/2>R/2$.

Finally if $t\ge rx$, the maximum of $X\cdot v$ over unit
vectors with $v\cdot e\le x$ is $tx+zA_0$. This follows by
maximizing $tq+z\sqrt{1-q^2}$ up to $q=x\le t/r$.
Thus
\[
 R^2\ge |Z|^2\ge(t-\ell x)^2+(z-\ell A_0)^2,\qquad
 z\ge\ell A_0-R\ge A_0-R\ge R/2.
\]
The determinant identity proves (3). In particular no two sites
of $H$ lie on the same radial ray.

If $z=R/2$, only the last case is possible. All bounds there
are equalities, so $\ell=1$, $|Z|=R$, $A_0=3R/2$ and $t=x$.
The maximizing vector has component $x$ along $e$ and component
$A_0$ along $(X-te)/z$. Hence
\[
                  Z=-R(X-te)/z,\qquad Z\cdot Y=-R^2/2,        \tag{4}
\]
since $X,Y$ have the same projection perpendicular to $e$.

## 3. Summing both subangles

Take a shortest pair $U,V\in H$ with smaller angular gap $\theta$.
With $r_U=|U|$, $r_V=|V|$,
\[
      2\sqrt{r_Ur_V}\sin(\theta/2)\le m,
\]
so (2) holds for $\theta$ and all its subangles; in particular
$\theta<\pi$. Suppose a third site $W\in H$ occurs strictly
between the rays on this shorter arc, giving positive gaps
$\beta,\theta-\beta$. Apply (3) to $U,W$ and $V,W$,
ordering each pair by radius. Then
\[
 \begin{split}
 \frac{mR}{2}\left(\frac1{r_U}+\frac1{r_V}\right)
 &\le |W|\,[\sin\beta+\sin(\theta-\beta)]\\
 &\le 2|W|\sin(\theta/2)
 \le\frac{m|W|}{\sqrt{r_Ur_V}}.
 \end{split}
\]
This forces $|W|\ge R$, so equality holds throughout:
$r_U=r_V$, $|W|=R$, both $|UW|=|VW|=m$, and both
perpendicular distances in (3) are $R/2$.
In each application the smaller-radius site can be chosen as
$U$ or $V$, respectively, so $Y=W$ in (4). The two resulting
partners are distinct, since they are nonzero and perpendicular
to different, nonparallel sides of the equilateral triangle
$UVW$. Both have radius $R$ and scalar product $-R^2/2$ with
$W$. They are therefore the two rotations by $\pm120^\circ$
of $W$. Equality $A_0=3R/2$ forces $R=D/\sqrt3$ by the bound
on $4A_0^2$. Thus these partners with $W$ form an equilateral
diameter triangle, impossible for $N>n$ by §1.

Every shortest pair in $H$ is therefore consecutive in radial
order. There are at most $|H|$ such pairs (also immediate for
$|H|\le2$). The planar diameter bound (also immediate from the
cyclic list in §1 of the matching proof) gives at most $n$
diameter pairs. When $i=0$ use the unit distance if $N\le n$, otherwise
use the shortest distance, as claimed. $\square$
