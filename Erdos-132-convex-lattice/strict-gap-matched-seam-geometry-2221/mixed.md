# Wider-scale mixed minimum geometry

Let a finite set of distinct planar sites have largest two distinct
distances $D>1$ and $1$ and minimum $m<1$. Put
$$
 p=D^2-1,\qquad \sigma=D-1,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Let $A$ be the diameter endpoints, called active; all other sites are
inactive. Write $B$ for inactive sites with a unit partner and $I$ for
the other inactive sites. A support of $X\in B$ means any unit
partner of $X$. Write $e_m$ for unordered counts of minimum pairs.

**Theorem.** Suppose there are at least two nontrivial components
of the diameter graph, and either
$$
 \text{(a)}\quad D\le1.16,\quad m<w,\qquad\text{or}\qquad
 \text{(b)}\quad D\le1.2,\quad m<\min(\sigma,.165).
$$
Then:

1. Active-inactive minimum pairs form a matching. If $P\in A,X\in B$
   satisfy $PX=m$, every support of $X$ is a diameter mate of $P$.
2. Each site of $I$ has at most three minimum neighbors in $A\cup B$.
   Those attaining three are independent in the minimum graph on $I$.
   In particular
   $e_m(I,A\cup B)\le3|I|-\tau$, where $\tau$ is the minimum
   vertex-cover size of that graph.
3. The minimum graph on $B$ has maximum degree two and no cycle
   of order at most eleven. For $|B|\ge3$ its edges join consecutive
   vertices in the strict convex order on $B$.
4. In (a), if $X,Y\in B$ have supports $U,V$ with $UV=D$, then
   $XY>2m$.

In (a) there are also two useful comparisons at the **closed**
threshold $w$ when $m\ge\sigma$: each active site has at most two
inactive neighbors within $w$; if an inactive site is within $w$ of
two distinct active sites, the latter have a common diameter mate and
are at distance at most $w$ from each other.

This extends the scale of [2202](../strict-gap-mixed-minimum-and-nonagon-2202/mixed.md).
The additional points are a weighted chord estimate, a perimeter
bound for cycles, and using different angular tolerances for the two
kinds of boundary contacts. We give the proof, including the pieces
of the earlier comparison used at this scale.

## 1. A weighted chord between opposite supports

Work in (a), so $w^2+\sqrt3w=p$, $\sigma<w<2\sigma/\sqrt3$
and $m<w<.181$. For a diameter $UV$ write
$$
 U=(-D/2,0),\quad V=(D/2,0),\quad
 H=\sqrt{1-D^2/4}>.814,\quad J=(0,H)
$$
allowing reflection across the horizontal axis. For any two inactive
sites $X,Y$, take a convex average $Z$ of them with weights
$\lambda,1-\lambda$ and put $v=\lambda(1-\lambda)XY^2$. Then
$$
                 JZ+\sqrt{1-v}\ \ge D .                       \tag{1}
$$
In fact the endpoints of any diameter in another component are
within one of $U,V$ and of both inactive sites. The mean-square
identity places both endpoints within $\sqrt{1-v}$ of $Z$.
If the left side of (1) were below $D$, contracting both endpoints
toward $J$ by a common factor in $(1/D,1]$ chosen so that both
enter its unit disk would leave them more than one apart in the
intersection of the three unit disks at $U,V,J$. This contradicts
the cap lemma of [2120 §1](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md).
One may also take $X=Y$, so in particular $JX\ge\sigma$.

Suppose $UX=VY=1$ and $XY\le2m$. Since the two crossed lengths are
at most one, $X,Y$ have horizontal coordinates $a,-b$, $a,b\ge0$,
with $s=a+b\le2m<.362$. Both absolute heights exceed $.33$
since $D/2+.362\le.942$, so they have the same sign; reflect to
make them positive. If $s=0$ both equal $J$, impossible. Otherwise
take weights $b/s,a/s$ so $Z=(0,y)$ and
$$
        y^2=H^2-c-v,\qquad c=2Dab/s\le Dm,\quad v\le m^2 .
$$
Indeed the endpoint squared heights at offsets $a,b$ have the
form $H^2-Da-a^2$, and the weighted horizontal second moment plus
the variance in height equals $v$. Thus the left side of (1) is
$$
           H-\sqrt{H^2-c-v}+\sqrt{1-v} .
$$
It increases in both $c,v$ (the first radical is smaller than
the second). Set $M=2\sigma/\sqrt3$ and increase the arguments to
$DM,M^2$. The first radical now equals
$y_0=\sqrt{1-(D/2+M)^2}>.643$ since $M<.185$. Hence the expression
minus one is at most
$$
 \frac{DM+M^2}{H+y_0}-\frac{M^2}{2}
 <\sigma\left(\frac{1.155}{1.457}
          +.16\left(\frac{2.489}{1.457}-\frac23\right)\right)
 <\sigma ,
$$
contradicting (1). This proves part 4, including the equality
test at $2m$.

For later use, let $\sigma\le r\le w$ and $\eta=r-\sigma$.
Then $\eta<.155\sigma,\ \eta<.134r,\ \eta<.025$. No inactive $X$
can be at distances in $[1-\eta,1]$ from both $U,V$. Indeed its
horizontal offset has modulus at most $\eta/D$ by subtraction;
its squared height is at least $H^2-2\eta$ by averaging. With
positive height $y>.78$, the drop $H-y$ is at most
$2\eta/(.814+.78)$. Hence $JX<\sigma$, even if $\eta=0$,
a contradiction.

One more comparison: suppose $P$ has diameter mate $U$,
$PX=m$ with $X$ inactive, and $Y\in B$ satisfies $XY=m$
with support $V$. Then **$UV$ is not a diameter**. Otherwise
$1-\eta\le UX\le1$ with $r=m$. Use the preceding coordinates:
$X$ must have horizontal coordinate $a>0$ (else $VX\ge UX$),
and $Y$ has coordinate $-b\le0$ with $s=a+b\le m$. Their squared
heights are at least $1-2\eta-(.58+.181)^2>.36$. Reflect to the
positive side; the same weighted calculation now gives
$$
     y^2\ge H^2-Dm/2-m^2/4-2\eta>.49,\qquad
     H-y\le \frac{(.58+.046+.268)m}{.814+.70}<\sigma .
$$
For the strict $.49$ comparison one can use
$H^2\ge1-.58^2,\ 2\eta<.268m$. This again contradicts (1).

## 2. Active contacts

In (b), or when $m<\sigma$, there is no active-inactive minimum
pair by the triangle inequality with a diameter mate. Otherwise
use (a) and $\sigma\le r\le w$. Suppose $P$ active has mate $U$,
and $PX=x\le r$ with $X$ inactive. Then $x\ge\sigma$,
$1-\eta\le u=UX\le1$ and
$$
 \cos\angle UPX\ge(p+x^2)/(2Dx)>\sqrt3/2,\qquad
 \cos\angle UXP\le(1+x^2-D^2)/(2x)\le-\sqrt3/2 .            \tag{2}
$$
Use $p\ge x^2+\sqrt3x$ and $2x\ge2\sigma>\sqrt3\sigma$;
the second comparison is strict for $x<w$. The cosine at $X$
increases with $u$. The cone of aperture less than $60^\circ$
about $PU$ allows at most one minimum neighbor. It also allows at
most two inactive neighbors up to $w$: among three some pair
would have angular separation at most $30^\circ$ and radii in
$[m,w]$, giving squared distance at most
$(w-m)^2+4w^2\sin^2(15^\circ)<m^2$ by $w<1.155m$.

When $x=m$ and $RX=1$, suppose $PR\le1$. Take $r=m$.
The near-unit exclusion in §1 rules out $UR=D$; we have $R\ne U$
and $UR\le1$. Then $\angle UXR\le\arccos(u/2)\le\pi/3+\eta/\sqrt3$
by the derivative on $[u/2,1/2]$. So (2) gives
$\angle RXP>\pi/2-.08m$ while $PR\le1$ would give
$\angle RXP\le\arccos(m/2)\le\pi/2-m/2$. This proves the support claim.

If two distinct active $P,Q$ both lie within $r$ of inactive $X$
and have common mate $U$, each ray $UP,UQ$ deviates from $UX$ by
at most $\arccos((D^2+1-r^2)/(2D))$. This follows by first using
the larger allowed opposite radius $r$, then $u\le1$ since
$D^2-r^2>1$. Consequently
$$
                 PQ^2\le4r^2-(p-r^2)^2\le r^2 ,
$$
strict for $r<w$. This excludes a shared inactive minimum neighbor.

Without a common mate take $PU=QV=D$ so that $PV,QU\le1$. The
four points are distinct since $PQ\le2r<D$. If $UV=D$, the
near-unit exclusion of §1 applies. Otherwise Ptolemy yields
$D^2\le PQ\cdot UV+PV\cdot QU\le PQ+1$. Because
$PQ\ge p\ge(\sqrt3+r)r>\sqrt2r$, the angle at $X$ between
$P,Q$ is obtuse. For this angle increasing the two incident
radii to $r$ can only increase the opposite chord, even if the
two radii started different. Thus
$$
     \angle PXQ\ge2\arcsin((\sqrt3+r)/2)\ge2\pi/3+2r .
$$
But $XU,XV\ge1-\eta>.975$ and $UV\le1$ give
$\angle UXV\le2\arcsin(1/(2(1-\eta)))\le\pi/3+.2r$,
using the arcsine derivative below $1.17$ up to $.513$.
Equation (2) places $XP,XQ$ within $\pi/6$ of the opposites
of $XU,XV$, a contradiction. This proves part 1 and the stated
closed-threshold comparisons.

## 3. Normals and the supported minimum graph

Use degrees through the rest of the proof. For each $X\in B$
choose any support $R$ and put $N_X=X-R$; this strictly exposes
$X$ against all other inactive $W$, since
$N_X\cdot(X-W)\ge |X-W|^2/2$. For $P\in A$ choose any mate $U$
and put $N_P=P-U$. Normal lengths are one and $D$ respectively.
For any two normals from sites at separation $l$ their vector
difference has length at most $D+l$, by subtraction. In particular
their smaller angular difference $\gamma$ satisfies
$2\sin(\gamma/2)\le D+l$. In both ranges
$$
             D+m<\sqrt2,\qquad D+3m<\sqrt3,\qquad
                         11m+\pi D<4\sqrt2 .                    \tag{3}
$$
Thus at $l=m$ directions differ by less than $90^\circ$, and
any family at mutual distances $\le3m$ fits an open arc of length
less than $120^\circ$. For the latter assertion lift around a
member in $(-120,120)$; the extreme difference is below $240$,
so cannot use the long way around.

For $|B|\ge3$ its sites are strictly convexly positioned. An edge
$XY$ of length $m$ cannot skip a $B$ vertex on both sides. In
fact, at a skipped $W$ the angle $XWY$ is at most $60^\circ$,
since the opposite side is shortest. The angular gap of the two
normals across this side of $XY$ is then greater than or equal to
$120^\circ$: in the frame $X=(0,0),Y=(m,0)$ with $W$ above,
$N_X$ points strictly past $90^\circ+\angle WXY$ and $N_Y$
strictly before $90^\circ-\angle XYW$ in their respective left
and right semicircles. Having skipped sites on both sides would
contradict (3). This proves consecutiveness and the degree bound.

If there is a cycle it uses all $t=|B|$ vertices. In convex cyclic
order the normal directions have that same order. At a vertex
the two incident minimum edges have included angle at least
$60^\circ$, so the outward cone has width at most $120^\circ$.
Each normal lies strictly inside its cone; hence each successive
directed gap is below $240^\circ$. By (3) it must in fact be below
$90^\circ$. The perimeter of the convex hull of these unit normals
is at least $4\sqrt2$, since at each such gap of radian measure
$x$ the chord $2\sin(x/2)$ is at least $2\sqrt2\,x/\pi$ by
concavity. But in every direction the projection width of the
normals is at most the width of $B$ plus $D$, since the supports
have diameter at most $D$. Integrating over a half-circle gives
an upper bound $tm+\pi D$ (for a convex polygon the width is half
the sum of the absolute edge projections, so the integral equals
the perimeter). This contradicts (3) for $t\le11$, proving part 3.

## 4. The unsupported layer

We record two sharper comparisons for the case in which a site
$Y\in I$ has an active minimum neighbor $P$. Necessarily (a)
holds and $m\ge\sigma$, since otherwise active-inactive minimum
edges are impossible. Among minimum neighbors of $Y$ in $B$,
support pairs cannot be at diameter by part 4. Thus the normals
of those neighbors differ by less than $90^\circ$ since
$1+2m<\sqrt2$. For one such neighbor and $P$, §1's last comparison
likewise excludes a diameter between the support and the chosen
mate. The cosine of their normal angle therefore has lower bound
$$
 \frac{1+D^2-(1+2m)^2}{2D}
 >\frac{1-2.268m-3.25m^2}{2(1.16)}>.20>\cos79^\circ ,
$$
where $D>1+\sqrt3m/2$. Thus all these directions together fit
an arc shorter than $90^\circ$.

For several inactive minimum neighbors of $Y$, the rays to them
are separated by at least $60^\circ$. A $B$ neighbor's normal
must prefer its own ray strictly among them, by exposure. Its
direction is therefore interior to the corresponding angular
cell bounded by the bisectors of adjacent gaps. Four $B$
neighbors are impossible: their normal arc from (3) would
traverse at least two whole cells of width at least $60^\circ$.

For three $B$ neighbors use just their three cells. Follow the
short arc of normals and represent the rays in the same order
by $0,\alpha,\lambda$, $0<\alpha<\lambda<360$. The normal arc
crosses both $\alpha/2$ and $(\alpha+\lambda)/2$, so
$\lambda<240$. If there is also an active minimum neighbor,
the stronger $90^\circ$ comparison gives $\lambda<180$, and
that active normal lies strictly between $0$ and $\lambda$:
indeed $(\alpha+\lambda)/2-90\ge0$ and $\alpha/2+90\le\lambda$.
Its ray from $Y$ is within $30^\circ$ of its normal by (2).
Outside the interval it would violate separation from an endpoint;
inside it would need a gap of at least $120^\circ$, impossible
since the other gap is at least $60^\circ$. By part 1 at most
one active neighbor occurs, so the degree into $A\cup B$ is at most
three.

Suppose adjacent $Y,Z\in I$ both attain three. All six contact
normals, allowing repetitions, fit the common lift of (3). Choose a
direction $v$ at angular distance **strictly** below $60^\circ$
from all $B$ normals and below $52^\circ$ from all active ones.
Indeed the corresponding open intervals intersect pairwise on
the lift. For two active normals use
$2\sin(\gamma/2)\le1+3m/D<1.543<2\sin52^\circ$.
For a mixed pair use
$$
 \cos\gamma\ge 1/(2D)-3m-9m^2/(2D)>-.27>\cos112^\circ .
$$
Pairwise intersection of finitely many intervals suffices.

We show the ray to $Z$ is **obtuse** to $v$.

* For three $B$ contacts the short lifted interval from first
  to last normal crosses the two bisectors above. Thus
  $(\alpha+\lambda)/2-60<v<\alpha/2+60$ and
  $|v-\lambda/2|<30$. The ray to $Z$ cannot enter either inside
  gap even if $\lambda\ge180$: for example at angle
  $\delta\in(0,\alpha)$ we would have $\alpha-\delta\ge60$
  and $\lambda\ge180$. The first normal would have to be
  strictly below $\delta/2$ to prefer its ray to this additional
  ray. The last normal remains above $(\alpha+\lambda)/2$,
  forcing normal spread greater than
  $(\lambda+\alpha-\delta)/2\ge120$, impossible. Reflect for
  the other gap. Outside these gaps, the ray is at angular
  distance at least $\lambda/2+60\ge120$ from $\lambda/2$,
  which proves the assertion.
* For an active $P$ and two $B$ contacts, set the direction of
  $N=N_P$ to zero. For every other inactive minimum neighbor
  $W$ of $Y$ we have
  $$
         \frac{N\cdot(W-Y)}{Dm}
           \le1-\frac{p+m^2}{2Dm}
           <1-\sqrt3/2<\cos82^\circ .
  $$
  Indeed $|U-W|\le1$ implies
  $N\cdot(P-W)\ge(p+|P-W|^2)/2$, and $|P-W|\ge m$.
  Thus in $(-180,180]$ each such ray has absolute angle greater
  than $82^\circ$. Each of the two $B$ rays is within $90^\circ$
  of its own normal by strict exposure against $Y$ and that normal
  is within $79^\circ$ of zero, so the ray has absolute angle below
  $169^\circ$. On the positive side no such $B$ ray at $\beta$
  can follow another inactive contact ray at $82<\delta<\beta$:
  its normal at $s\in(-79,79)$ would have
  $0<\delta-s<\beta-s<90$ (use $\beta-s<248$ and exposure)
  and prefer the nearer ray. Reflect on the negative side. Thus
  the two $B$ rays are on opposite sides, and the ray to $Z$
  on either side is beyond the corresponding ray by at least
  $60^\circ$, hence more than $142^\circ$ from zero, including
  the antipodal possibility. Its angle with $v$ exceeds $90^\circ$.

Interchanging $Y,Z$ gives the impossible same conclusion for the
opposite ray. Thus the sites with fewer than three contacts form
a vertex cover of the minimum graph on $I$, proving part 2. $\square$
