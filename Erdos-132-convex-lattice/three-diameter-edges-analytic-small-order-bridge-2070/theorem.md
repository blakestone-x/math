# Five unit legs at three diameter pairs: exact survival at the third distance

Suppose the entire diameter graph of $n$ distinct planar sites
consists of three disjoint edges and isolated vertices. Scale the second
largest distinct distance to one. Write $D>1$ for the diameter, and
$A$ for its six endpoints in cyclic order. A leg is a pair of active
sites two cyclic steps apart in $A$. An unsupported site is one having
neither a diameter neighbor nor a unit neighbor.

**Theorem.** If exactly five of the six legs are unit, the third largest
distinct distance $d$ satisfies
$$
        d^2+d\ \ge\ D^2,\qquad 1-d^2<3(D^2-1).                 \tag{1}
$$
Every circle at an active center contributes a positive arc to the
intersection of the six closed disks of radius $d$. In particular an
unsupported site has at most **two** active neighbors at distance $d$.

This statement does not assume absence of unit pairs between
nonactive sites or richness of the second distance. The six-unit-leg
case is not part of (1). The proof uses the first-collapse method of
[1926](../diameter-matching-circumradius-barrier-1926/theorem.md),
with a separate estimate for three diameter pairs.

## 1. The two trapezoids

Each active vertex is strictly exposed by its mate's enclosing
diameter disk. Disjoint diameters cross by strict diagonal sums, so
the cyclic order may be written
$$
           P,T,Q,P',U,V,\qquad PP'=TU=QV=D ,
$$
where the sole nonunit leg is $UQ$. Pair names denote lengths.
Active sides are subunit: a unit side and the disjoint diameter
avoiding its two endpoint mate pairs would be noncrossing with sum
$1+D$ and both crossing diagonals at most one. Thus $d$ exists and
$UQ,TQ,UV\le d$. Also $D\le2/\sqrt3$ by choosing two directed
diameters at angle at most $\pi/3$ among the three unoriented
directions, then adding their vectors and using the two cross bounds.

Put $a=PT,\ b=PV,\ p=D^2-1,\ \delta=1-d^2$.
The triangle $TP'V$ is unit equilateral. We claim
$$
          U=P'+p(P-T)/a^2,\qquad Q=P'+p(P-V)/b^2.              \tag{2}
$$
For example $PTP'U$ is strictly convex in the order displayed.
Its two diagonals have length $D$, and $TP'=UP=1$. Hence $P',U$
are mirror images across the perpendicular bisector of $PT$ by
their distances to $P,T$ and their being on the same side of $PT$.
Since $(P'-T)\cdot(P-T)=(1+a^2-D^2)/2$, reflection gives the
first formula; the other follows on reversing.

Subtracting (2) and squaring gives $UQ=p/(ab)$ since $TV=1$.
Using $2(P'-T)\cdot(P-V)=a^2-D^2$ and its reflection yields
$$
            TQ^2=1-p(1-a^2)/b^2,\qquad
            UV^2=1-p(1-b^2)/a^2.                              \tag{3}
$$
As a result
$$
 \delta\le p\min\!\left\{\frac{1-a^2}{b^2},\frac{1-b^2}{a^2}\right\}
 \le\frac{p}{ab}\sqrt{(1-a^2)(1-b^2)}
 \le\frac{p}{ab}(1-ab)=UQ-p\le d-p.
$$
The comparison with $1-ab$ is just $(a-b)^2\ge0$.
This proves the first bound of (1). Also $a+b>1$ by strict
convexity, so
$\max(a^2+3b^2,3a^2+b^2)\ge2(a^2+b^2)>1$.
Thus the minimum of ratios is strictly below three, proving the
second bound without a four-pair assumption.

## 2. A strict threshold

Write $c=D-\sqrt3/2$, so $0<c<1/2$, and set
$$
                       R_* = c/2+1/(8c).
$$
We show $d>R_*$. All decimal bounds here are terminating rationals.

* If $1<D\le13/12$, put $u=2c$, so $.267<u<.435$ and
  $0<p\le25/144<.174$. Direct expansion gives
  $D-R_*=p/u$ and $1-R_*^2=(p/u)(\sqrt3-p/u)$.
  Therefore
  $$
      \frac{1-R_*^2}{p}>
      \frac{1.732-.174/u}{u}
      \ \ge\ \frac{1.732-.174/.435}{.435}>3 .
  $$
  The middle function decreases on this range since
  $1.732\cdot.267>2\cdot.174$. Apply the second bound of (1).
* If $13/12\le D\le2/\sqrt3$, then $c>.216$ since
  $\sqrt3<1.733$. The function $c/2+1/(8c)$ decreases for
  $0<c<1/2$, so $R_*<.108+1/(8\cdot.216)<.69$.
  Since $.69^2+.69<(13/12)^2$, the first bound of (1)
  gives $d>.69$.

## 3. No first collapse

For $r\in[d,1]$, let $K_r$ be the intersection of the six closed
radius-$r$ disks at $A$. Say a center survives when its circle has
a point strictly inside all five other disks. At $r=1$ every center
survives: the unit step toward its mate is interior on the diameter,
whose ends are within one of each remaining center, and is also
strictly within one of the mate. Simultaneous survival is relatively
open by radial continuation of strict witnesses.

During simultaneous survival each circle meets $K_r$ in a positive
closed arc, as each other disk cuts out a short arc. The arcs occur
in cyclic active order: their negative outward normals strictly
expose the corresponding centers among $A$ by expanding the disk
inequalities. The intersection has interior by moving a strict
witness slightly inward; hence tight normals at a common point are
in an open semicircle. Three circles cannot meet there, since an
intermediate normal would lose both nearby arc directions to the
other two disks, contradicting connectedness and positive length.
Thus successive arcs meet at their junctions.

If any center fails to survive, take the largest failing radius
$R\in[d,1)$ and a sequence of larger radii decreasing to $R$.
Take simultaneous subsequential limits of all successive junctions.
At a failed center $M$ the two limiting junctions must coincide.
Otherwise the open short arc between them would be strictly inside
every other disk, by the short-arc cuts on its circle. In particular
the points could not be antipodal. Thus the common limit $X$
satisfies
$$
             XL=XM=XN=R,\qquad A\subseteq\overline B(X,R)
$$
where $L,N$ are the active neighbors of $M$ before any collapse.
This also handles simultaneous failures.

The angle $LMN$ must be obtuse. Otherwise the arc $LN$ away
from $M$ on this circle would be minor or semicircular. All
remaining active vertices would lie in its closed cap, since
they are inside the enclosing disk on the side of $LN$ opposite
to $M$. This cap, including $L,N$, has diameter $LN$ by chord
monotonicity and taking a convex hull. **The mate of $L$ belongs
to this cap as well**: neither $M$ nor $N$ is its mate. Thus a
pair at $D$ would lie in a cap of diameter $LN\le1$, impossible.
This uses no diameter edge disjoint from $L,M,N$.

Put $z=LN\le1$. In coordinates $L,N=(\mp z/2,0)$ take $M$
above their line. The obtuse angle puts $M$ on the upper minor
arc with center $X=(0,-\sqrt{R^2-z^2/4})$, projecting strictly
between the ends. Its mate lies in the unit lens at $L,N$.
The farthest lens point from $M$ is the lower corner:
an antipodal maximum on a smooth boundary arc would point
away from the other center. Since $R<1$, distance to this
corner along the upper arc is greatest at the summit. Hence
$$
 D\le\sqrt{1-z^2/4}+R-\sqrt{R^2-z^2/4}
    \le\sqrt3/2+R-\sqrt{R^2-1/4}.
$$
The second inequality follows by increasing $z$ to one:
the derivative is nonnegative for $R<1$ and $R\ge d>1/2$
by (1). Rearranging and squaring gives $2Rc\le c^2+1/4$,
that is $R\le R_*<d$, impossible.

Thus all six circles survive at $d$, and no point of $K_d$
has three tight constraints. An unsupported site lies in $K_d$,
proving the assertion.

## 4. Consequence for the no-cut theorem

This gives an analytic replacement for the finite comparison
in [2056 §3](https://github.com/blakestone-x/math/blob/25d6987b2eaa2de620a8946475896731def7fca4/Erdos-132-convex-lattice/three-diameter-edges-no-cuts-2056/theorem.md).
Use the hypotheses there: no cut, at least one unsupported
site, and second-distance multiplicity greater than $n$.
When all six legs are unit use the full-cross result, as before.
In the remaining branch with $D+d\le2$, the argument up to
(5) of 2056 has exactly one missing leg, three selected junctions
and one unsupported site; in particular $n\ge10$. Every boundary
site is strictly within $d$ of that pin. Replace the five possible
active contacts in (5) by two from the theorem here. This gives
$$
             \mu(d)\le 2+2+3+1+2=10\le n .
$$
No order classification is needed. Consequently **the third
distance itself is rare** in the no-cut case under the two extra
hypotheses above, for both signs of $D+d-2$. With no unsupported
site the separately cited supported theorem can still supply a
different, short rare distance. The argument above does not assume
any change to the earlier proof or to its finite comparison.
