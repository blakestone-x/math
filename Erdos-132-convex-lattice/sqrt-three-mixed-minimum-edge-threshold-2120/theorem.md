# A square-root-three threshold for inheritance of long contacts

Use the notation of
[2116](../mixed-minimum-edges-supported-density-layers-2116/theorem.md).
The three largest distinct planar distances are $D>1>d$, the minimum
is $m$, and
$$
 s=(1-d^2)/m,\qquad \sigma=D-1,\qquad
 w_*=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
The classes $A,B,I$ are the diameter endpoints, the other sites with
a unit partner, and the sites with neither a diameter nor a unit partner.
Write $a,b,i$ for their sizes, $n=a+b+i$. A mixed edge means $XY=m$
with $X\in B,Y\in I$. Unit supports may themselves be inactive.

This note weakens the numerical threshold of 2116 under an extra
component hypothesis. It is **not** a replacement for its unrestricted
local statement.

**Theorem.** Suppose the diameter graph is a forest with at least
four nontrivial components, all pairs of leaves sharing a diameter
neighbor have separation $>w_*$, and $m\le w_*$. Assume every site
in $I$ has at least one $d$-partner. Then the minimum is rare
($\mu(m)\le n$, counting unordered pairs) under either condition:

1. $s+m>\sqrt3$ and every site in $I$ incident with a mixed edge
   has at least two $d$-partners;
2. $s^2+sm+m^2>3$, $m<\sigma$ and $i\le a$.

In particular the common threshold $s\ge\sqrt3$, **including equality**,
suffices for either numerical test. A selected seam suffices for
$m\le w_*$, by [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md).
There is no restriction excluding unit pairs within $B$.

## 1. The cap of three unit disks

Suppose two points $P,T$ are separated by $L\in[1,5/4)$ and
$J$ is a common point of their unit circles. The intersection of
the three closed unit disks at $P,T,J$ has diameter at most one.

Indeed the directions from $J$ to $P,T$ make an angle at least
$\pi/3$ and less than $\pi$. The intersection lies also in every
unit disk centered on the intervening short arc of the unit circle
about $J$. To see this put $J$ at zero. For any point $Z$ of the
intersection, both unit directions $u$ of the endpoints satisfy
$Z\cdot u\ge |Z|^2/2$. Each intermediate unit direction is a
nonnegative combination of these two with coefficient sum at least
one, proving the same inequality. Choosing two of the directions
$\pi/3$ apart places the intersection inside the common unit disks
at the three vertices of a unit equilateral triangle.

For completeness this last body has width at most one in every
direction. At each vertex the two unit vectors pointing to that
vertex from the other two are outward supporting normals, by the
corresponding disks. So is any direction between them. The three
such cones of aperture $\pi/3$, together with their negatives,
cover all directions. In any one of these cones the vertex gives
the upper supporting line and its own unit disk bounds the opposite
projection by one. This proves the cap claim.

## 2. A forbidden witness pair

The following local argument needs only $D<5/4$, $m\le w_*$,
$s+m>\sqrt3$, and at least **three** nontrivial components of
the diameter graph (no forest assumption). Let $XY=m$ be mixed,
let $XP=1$, and suppose $YT=d$ but $XT\ne1$. We show this is
impossible. We have $m\le w_*<.28$, $d\ge PY\ge1-m>m$, and
$XT\le d$. The four named sites are distinct, since $XP=1$,
$XY=m<d$, and $XT\ne1$.

Set $k=(s+m)/2>\sqrt3/2$. The local endpoint comparison
[2116 §1, (3)](../mixed-minimum-edges-supported-density-layers-2116/theorem.md)
gives
$$
                  PT^2\ge1+d^2-mk-\sqrt{(4d^2-m^2)(1-k^2)} .
$$
That comparison uses just $X=(0,0)$, $Y=(m,0)$, the first
coordinate of the unit vector $P$ at least $k$, and
$k>m/(2d)$, which hold here. Explicitly the possible $T$ form
the arc about $Y$ of radius $d$ with first coordinate $\le m/2$.
The closest point to $P$ must be an endpoint since the ray $YP$
points strictly right; at an endpoint the dot product bound
decreases with the first coordinate of $P$ from $k$ to one.
As $k\le1$, $1-mk>0$, and
$$
       (1-mk)^2-(4d^2-m^2)(1-k^2)=(4k^2-3)d^2>0,
$$
we get $PT>d$. Thus $L=PT$ is **one or the diameter**.

Put $P,T=(\mp L/2,0)$, $Y=(u,v)$, reflecting to make $v\ge0$.
Take $J=(0,H)$, $H=\sqrt{1-L^2/4}$. Both distances from $Y$
to $P,T$ are in $[1-m,d]$. Thus
$$
 |u|\le\frac{d^2-(1-m)^2}{2L}
      =\frac{(2-s-m)m}{2L}<.14m,\qquad
 \sqrt{(1-m)^2-L^2/4}\le v\le H.
$$
For the lower bound use the nearer center, whose horizontal
difference is at most $L/2$ since $|u|<L/2$; for the upper
bound use the farther. The lower radical is $>.35$ even with
$m=.28,\ L=5/4$. By concavity of $f(z)=\sqrt{z^2-L^2/4}$
on $[.72,1]$, the slope of the chord from $1-m$ to 1 is
at most that from $.72$ to 1. Hence
$$
 \frac{H-v}{m}\le\frac{1-.72^2}{.28(f(1)+f(.72))}
     <\frac{1.72}{.78+.35}<1.53 .
$$
Consequently $JY<1.54m$. But
$$
 \frac{D-d}{m}=\frac{\sigma}m+\frac{s}{1+d}
 \ge\frac{\sigma}{w_*}+\frac{s}{1+d}
 >\frac{\sqrt3}2+\frac{\sqrt3-.28}{2}>1.54 ,
$$
using $\sqrt{D^2-1/4}\ge D\sqrt3/2$. Thus $JY<D-d$.

Select a nontrivial component containing neither $P$ nor $T$ and
take any diameter from it. Both its ends are within one of $P,T$
by choice of component; they are within **$d$** of $Y$ because
$Y\in I$, not merely by disjointness. Hence both are within
$r=\max(1,d+JY)<D$ of $J$. Contract them about $J$ by $1/r$.
The two closed unit disks at $P,T$ contain $J$, so both contracted
points remain in those disks and now lie in the unit disk at $J$.
Their separation $D/r>1$ contradicts §1. We have proved that each
$d$-partner of $Y$ must be a unit support of $X$.

## 3. Counting with the two thresholds

The condition $s^2+sm+m^2>3$ implies $s+m>\sqrt3$. Under this
latter threshold each $X\in B$ has at most one mixed neighbor:
for fixed unit support $P$, all such rays from $X$ have cosine
at least $k>\sqrt3/2$ with $XP$, giving pairwise spread less
than $\pi/3$. Also, if $XY$ is mixed and $X'\in B$ satisfies
$XX'=m$, then $X'$ must be unit from **every** support $P$ of
$X$. Otherwise $PX'\le d$ gives the same strict cone for
$XX'$ and $XY$, contrary to $X'Y\ge m$. Two such shared
supports are impossible, as the unit-circle intersections
at $X,X'$ have separation $\sqrt{4-m^2}>D$.

Under the second threshold, each $Y\in I$ also has at most
one mixed neighbor. Fix any $d$-partner $T$ of $Y$. Then
$XT=1$ by §2 for each mixed neighbor. Its direction at $Y$
makes angle with the ray opposite $YT$ of cosine
$(s-m)/(2d)>\sqrt3/2$, since $s>m$ and
$(s-m)^2-3d^2=s^2+sm+m^2-3>0$. This proves uniqueness.
We do **not** need this last claim under the first threshold.

By [2106 §§1–3](../minimum-distance-rarity-supported-forests-2106/theorem.md)
the forest hypotheses give $D<1.084$, $d\ge D/\sqrt2$,
no minimum pair within $A$, and at most one minimum neighbor
at each active site. Both $B$ and $I$ induce minimum graphs
of maximum degree two by the two supported-layer tests there:
$m\le w_*<.102$, $d>.7$, and all members have the required
witnesses. No absence of mixed edges is used for those degree tests.

With $z$ mixed edges, condition 1 gives $z$ distinct $B$-ends,
each multiply supported by §2, hence each isolated in the
minimum graph on $B$. Thus
$$
                 \mu(m)\le a+(b-z)+i+z=n .
$$
Under condition 2 there is no active-inactive minimum edge
since its separation would be at least $\sigma$ by a diameter
mate. Now $z\le i$ by uniqueness at the other end, and
$$
                 \mu(m)\le b+i+z\le b+i+a=n .
$$
The counts include $z=0$ without requiring a mixed witness to
exist. The diameter also occurs fewer than $n$ times by the
forest hypothesis. $\square$

This proof is analytic. Neither a connected-forest extension nor
an unconditional rarity result for the minimum is asserted.
