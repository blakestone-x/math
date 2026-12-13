# Mixed minimum edges between the unit and third-distance layers

Let a finite set of $n$ distinct planar points have three largest
distinct distances $D>1>d$ after scaling, minimum distance $m$, and
unordered multiplicities $\mu$. Write
$$
  \delta=1-d^2,\qquad s=\delta/m,\qquad c=D\sqrt{4-D^2}.
$$
We will use the threshold
$$
                  1<D<\sqrt2,\qquad s\ge c .                  \tag{1}
$$
In particular $s\ge c>\sqrt3$ since $D^2(4-D^2)$ increases
from 3 to 4. Use the partition of
[2106](../minimum-distance-rarity-supported-forests-2106/theorem.md):
$A$ consists of all diameter endpoints, $B$ of inactive sites
with a unit partner, and $I$ of inactive sites without one.
Write $a,b,i$ for their sizes. A site in $I$ sees **every** site
within distance $d$, and a site in $B$ sees every site within one.
A unit support of a site means any of its unit partners, not
necessarily active. A mixed edge below means a minimum pair
between $B$ and $I$.

## 1. Local inheritance and isolation

**Lemma.** Under (1) let $X\in B$, $Y\in I$, $XY=m$.
Then:

* Each $d$-partner of $Y$ is a unit support of $X$.
* $X$ has no second neighbor in $I$ at $m$. If $Y$ has a
  $d$-partner, it has no second neighbor in $B$ at $m$.
* If $X$ has two or more unit supports (in particular if $Y$
  has two or more $d$-partners), $X$ has no neighbor in $B$
  at $m$.

These assertions need no diameter-graph hypothesis.

**Proof.** Put $X=(0,0)$, $Y=(m,0)$ and choose a unit support $P$
of $X$. Necessarily $1\le m+d$ by $PY\le d$, so
$$
       m\le 2-s,\qquad m\le q:=2-c<2-\sqrt3<.27.
$$
Here $q>0$; in particular $d\ge1-m>m$. The first coordinate of
$P$ is at least
$$
          k=\frac{\delta+m^2}{2m}=\frac{s+m}{2}>\sqrt3/2.     \tag{2}
$$
Thus $k\le1$, $P$ points within a strict $30^\circ$ cone half-angle
about $XY$, and conversely for **fixed** support $P$ every minimum
neighbor in $I$ points within this same half-angle about $XP$.
Two such neighbors would be strictly closer than $m$.

Suppose $YT=d$ but $XT\ne1$. Since $X$ is inactive, $XT\le d$.
Also $T$ differs from $X,Y,P$. The circular arc $YT=d,\ XT\le d$
is the part of that circle with first coordinate at most $m/2$.
On it the point nearest $P$ is one of the endpoints: the ray
$YP$ points strictly right by (2), so the full-circle closest
point is outside this arc, and the antipode is a maximum.
The two endpoints are
$(m/2,\pm\sqrt{d^2-m^2/4})$. Consequently
$$
 PT^2 \ge 1+d^2-mk-\sqrt{(4d^2-m^2)(1-k^2)}.                \tag{3}
$$
Indeed for $P=(u,v)$ the dot product with either endpoint
is at most $mk/2+\sqrt{d^2-m^2/4}\sqrt{1-k^2}$: the function
$mu/2+\sqrt{d^2-m^2/4}\sqrt{1-u^2}$ decreases on $[k,1]$
because $k>m/(2d)$.

The right side of (3) exceeds $D^2$. To see the sign before
squaring, use $s\le2-m,\ k\le1,\ m\le q$ to obtain
$$
 1+d^2-D^2-mk \ge 2-D^2-3m+m^2
 \ge 2-D^2-3q+q^2
 =D^2(3-D^2)-c>0 ,
$$
since $D^2(3-D^2)\ge2>c$. Direct expansion gives
$$
 (1+d^2-D^2-mk)^2-(4d^2-m^2)(1-k^2)
   = s^2-c^2+ms(3D^2-s^2)+D^2m^2 .
$$
With $D,m$ fixed the right side is increasing from $s=c$
up to the actual $s$: its derivative $2s+3m(D^2-s^2)$ is at
least $2\sqrt3-9(.27)>0$. At $s=c$ it is strictly positive
because $3D^2-c^2=D^2(D^2-1)>0$. This contradicts $PT\le D$
and proves inheritance, **including equality in (1)**.

Fix a $d$-partner $T$ of $Y$ if there is one. Every mixed
neighbor $X$ now satisfies $XT=1$, so its ray from $Y$ makes
an angle with the ray opposite $YT$ of cosine
$$
              \frac{s-m}{2d}>\sqrt3/2,
$$
by $(s-m)^2-3d^2=s^2-3+sm+m^2>0$ and $s>m$. This gives
the claimed uniqueness at $Y$.

Finally suppose $X$ has distinct unit supports $P,Q$ and a
neighbor $X'\in B$ at $m$. It differs from $P,Q,Y$ since
$m<1$ and $B,I$ are disjoint. If $X'P<1$, then $X'P\le d$
and $XX'$ makes angle at most $\alpha=\arccos k<\pi/6$
with $XP$, exactly as in (2). So does $XY$, impossible by
$X'Y\ge m$. Hence $X'P=1$, and likewise $X'Q=1$.
For clarity, even sharing just one support while missing the
other would require the two support rays at $X$ to be separated
by at least $\beta-\alpha>\pi/3$, with $\beta=\arccos(m/2)$:
indeed
$$
 \cos(\beta-\pi/3)=m/4+(\sqrt3/2)\sqrt{1-m^2/4}<k .
$$
But both rays are within $\alpha$ of $XY$. Sharing both
supports is impossible as well. They would be the two unit
circle intersections about $X,X'$, separated by
$\sqrt{4-m^2}>D$, contradicting the diameter. $\square$

## 2. A global inventory

Let $e$ count the minimum edges touching $A$, counting an
active-active pair just once. Assume (1) and that **every site
in $I$ has at least one $d$-partner**. Suppose a mixed edge exists.
Let $u$ be the number of mixed edges whose $B$-end has just one
unit support. Then
$$
 \boxed{\ \mu(m)\le e+b+i+u,\qquad
 u\le\#\{Y\in I:Y\text{ has just one }d\text{-partner}\}.\ } \tag{4}
$$
In particular $e+u\le a$ suffices for rarity.

Here is the count. By the lemma the mixed edges are a matching;
inheritance gives the second inequality in (4). Both the $B$
and $I$ layers induce minimum graphs of maximum degree at most
two, as we now verify. We use only the supported-layer test in
[2106 §2](../minimum-distance-rarity-supported-forests-2106/theorem.md):
if every point of a layer has a witness at radius $r$ whose
closed disk covers the layer, it suffices that $m<r$ and
$$
                  r^2+(r-m)^2+r(r-m)>D^2.
$$
That test uses these inequalities alone, without any further
restriction on $D$. Here the radii are one for $B$ and $d$
for $I$. The existence of a mixed edge implies
$m\le q<.27$ and $d\ge1-m$, as above. Since
$0<q<2-\sqrt3$, squaring gives
$\sqrt{4q-q^2}\ge(2+\sqrt3)q$, so
$$
         D^2=2-\sqrt{4q-q^2}\le 2-(2+\sqrt3)q .
$$
For either radius the left side of the test is at least
$3-9q+7q^2$ by $r\ge1-q$. Its difference from the last upper
bound is $1-(7-\sqrt3)q+7q^2>0$, with discriminant
$24-14\sqrt3<0$. This proves the degree assertions.

Thus $I$ contributes at most $i$ internal edges. If the matching
has size $z$, its $z-u$ multiply supported $B$-ends have no
neighbors within $B$ by §1. So $B$ contributes at most
$b-(z-u)$ internal edges. Adding $z$ and $e$ proves (4).
We do not infer $m\le q$ in the absence of mixed edges.

## 3. Minimum rarity in forests

**Corollary.** Suppose the diameter graph is a forest with at
least four nontrivial components. Put
$$
       \sigma=D-1,\qquad w_*=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Assume all pairs of leaves sharing a diameter neighbor are
separated by more than $w_*$, $m\le w_*$, and every member
of $I$ has at least one $d$-partner. Under (1), either of the
following extra hypotheses suffices for $\mu(m)\le n$:

1. Every member of $I$ incident with a mixed edge has at least
   two $d$-partners.
2. $m<\sigma$ and $i\le a$.

As in 2106, the separation hypothesis is automatic for path
forests without three-vertex components. A selected seam
(two mates of one active site with a common inactive unit
partner) suffices for $m\le w_*$. In these cases the diameter
and the minimum are two distinct rare distances.

**Proof.** By [2106 §§1,3](../minimum-distance-rarity-supported-forests-2106/theorem.md)
there are no active-active minimum edges, $e\le a$, $D<1.084$
and $d\ge D/\sqrt2$. When there are no mixed edges,
[2106 §2](../minimum-distance-rarity-supported-forests-2106/theorem.md)
gives at most $b+i$ edges within the two inactive layers:
its two radius tests apply since $m\le w_*<.102$ and
$d\ge D/\sqrt2$. The hypothesis $m<1-d$ in that earlier
corollary was used only to eliminate mixed edges, already
absent here.

Otherwise (4) applies. In the first case $u=0$ by inheritance;
in the second, no active-inactive minimum is possible, since
a diameter mate gives separation at least $\sigma$. Thus
$e=0$ and $u\le i\le a$. These conclusions give the required
bound in both cases. The first case permits $m=\sigma$ or
larger, and neither case assumes a strict inequality at $1-d$.
A forest has fewer than $n$ diameter edges. $\square$

The argument is analytic. This is not an unrestricted minimum
bound for forests: both the threshold in (1) and the layer
hypotheses are used.
