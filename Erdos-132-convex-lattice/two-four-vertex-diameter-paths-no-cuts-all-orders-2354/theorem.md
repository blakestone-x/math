# Two four-vertex diameter paths without unit cuts at every order

Let $n$ distinct planar sites have two disjoint paths on four
vertices as the whole diameter graph apart from isolates.
Normalize the three greatest lengths as $D>1>d$, and suppose
**no cut**: no two diameter isolates are a unit apart.
Write $\mu$ for the number of unordered pairs at a given
length, and put
$$
     p=D^2-1,\quad \delta=1-d^2,\quad
     \lambda=\delta/p,\quad \sigma=D-1.
$$

**Theorem.** If $\delta\le p$ and $\mu(1)>n$, then
$$
                  \mu(1)+\mu(d)\le 2n+1,\qquad \mu(d)\le n.
$$
There is no hypothesis on which junctions are occupied, the
number of lengths, the minimum separation, or the hull size.

**Corollary.** Under the graph and no-cut conditions, at
every deficit there are two distinct realized distances with at
most $n$ pairs each. Indeed $n\ge8$, the diameter occurs six
times, and a length below one exists by §1. For $\delta>p$
use [2160](../all-high-deficit-diameter-forests-2160/theorem.md),
which need not give the displayed joint estimate.

This is a computer-assisted result. We use the ordered-contact
method of [2232](../two-components-hinge-star-no-cuts-2232/theorem.md)
and [2339](../two-four-vertex-diameter-paths-one-jump-all-orders-2339/theorem.md)
with different hypotheses. In particular both jumps are now
vacant and **both** components have a three-edge switch.
The proof includes an exterior lens estimate for arbitrary
insertions and a reflection obstruction when all six marks
are present.

## 1. Octagon and boundary

Call a diameter endpoint active and let $H$ be their polygon.
Use **high** for lengths $D,1$, **low** for lengths below one,
**mark** for an active unit pair and **tie** for a pair at $d$.

The diameter disks at mates strictly expose all actives.
Disjoint diameters cross, since otherwise the sum of the
diagonals in their strict quadrilateral would exceed $2D$.
The four terminal edges in the two paths are a crossing
matching. Thus each joins opposite vertices of the octagon:
each other matching edge has one end on either side. Each
middle diameter must cross both matching edges of the other
path, so its two ends are at least three steps apart in this
order, hence exactly three in the shorter direction since
four would repeat a matching edge. Each path therefore uses
two adjacent matching positions and their opposites. Up to
reflection and naming, take
$$
 \begin{array}{c|l}
 H&P,Q,A,B,U,V,C,F\\
 \text{diameters}&PU,UQ,QV,AC,BF,\text{ and }BC\ (0)
                                      \text{ or }AF\ (1)\\
 \text{possible marks}&PV,QC,AV,BP,FU,\text{ and }AF\ (0)
                                      \text{ or }BC\ (1).
 \end{array}
$$
Tags 0 and 1 allow the two middle-edge choices in the second
path. For the mark list, any noncrossing disjoint diameter
and unit need both diagonals diametral by strict diagonal sum.
The routine **marks** checks the resulting list directly.
In particular every side is low, without needing to assume
the existence of $d$ first.

Consecutive projective gaps among the four matching directions
sum to $\pi$. A gap $\xi$ is at least $2\tau$ in the same path
and $2\psi$ between paths, where
$$
       \tau=\arccos((1+1/D)/2),\qquad \psi=\arccos(1/D).
$$
Indeed orient the two diameters at the indicated angle. Their
sum has norm $2D\cos(\xi/2)$, at most $D+1$ by exchanging
heads since two more diameters would form a cycle, and at most
two between paths. At least two gaps change path. Thus
$\tau+\psi\le\pi/4$ and $D<1.12$: at $D=28/25$ the cosine
of the sum is $(1325-\sqrt{159\cdot327})/1568<.7$.
Assume henceforth $\delta\le p$. Then
$$
      0<\delta\le p<.255,\qquad d>.86,\qquad
                    D^2<2d^2<1+d^2.                         \tag{1}
$$

A **seam** is a side whose endpoints have a common diameter
mate (pivot): $PQ,UV,AB,CF$. The other sides form two
**jumps**, each with a pair of legs:
$$
               (FP,BU;\ FU,BP),\qquad (QA,VC;\ QC,AV).
$$
In each quadrilateral the diagonals are matching diameters.
The two remaining possible marks are the unused path corners.

Let $\mathcal K$ be the intersection of the active unit disks.
Its interior contains the center of the active bounding box
since $D/\sqrt2<1$. By [2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
every active circle contributes a connected positive arc,
with no triple contacts: no mate is interior to a fan.
The arcs occur in center order by the rotating reversed outward
normals exposing the centers. Thus each side $ab$ has a single
junction $J(ab)$ common to its two circles on this boundary.
Each isolate belongs to $\mathcal K$. Those on the boundary
form $E$: there are $s$ singles supported at one active in an
open arc, and $j$ **selected** junctions, each supported at
its two ends. The remaining $i$ isolates form $I$, the pins
without any high partner. The no-cut condition gives, with
$e$ marks and assuming $\mu(1)>n$,
$$
 \begin{aligned}
 n&=8+s+j+i,\qquad \mu(1)=e+s+2j,\\
 0&\le i\le r:=e+j-9\le5,\qquad \mu(1)-n-1=r-i.            \tag{2}
 \end{aligned}
$$

## 2. Visibility, controls and ordered positions

At a seam of span $x$, take endpoints $(\mp x/2,0)$ and
pivot $O=(0,H_1)$, where
$$
           H_1=\sqrt{D^2-x^2/4},\qquad H_0=\sqrt{1-x^2/4}.
$$
The junction is $J=(0,H_0)$, since the other choice misses
the pivot disk. Every point within one of both ends is at
height at most $H_0$, hence strictly closer to $J$ than to
$O$. In particular $J$ sees every isolate within one and the
actives too since it belongs to $\mathcal K$. Thus each active
is visible at scale one in the sense of [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md):
a unit disk contains the set and has that active on its circle.

For a junction **controlled** by a set of actives we use the
following strict inequality: for any actual site distinct
from and within one of both supporting centers, its distance
to the junction is less than its maximum distance to those
controllers. At a seam take the pivot. For a jump having at
least one marked leg, assign to each junction the two endpoints
of the opposite side. This is [2210 §3 (3)](../two-diameter-stars-one-occupied-jump-2210/theorem.md):
the diagonals of the four active sites have length $D$,
the bases are low, one leg is unit and the other at most one.
To see the comparison, write the side as $ab$, opposite $gh$
with $ag=bh=D$, $ah=1$, reversing if needed. A unit step from
$a$ toward $g$ is strictly within one of $b$ by convexity,
whereas $h$ is outside. The junction lies strictly between
the step and $h$ on the unit circle, by the order of the
rays to $b,g,h$ and the inward angle property below. The tested
site sees a strictly smaller distance inside this short arc than
the larger endpoint distance: all these rays and the tested
ray from $a$ are acute to $ag$ by the diameter bound. Extending
the step to $g$ cannot decrease its distance to the tested site.
Give no control to either junction of an unmarked jump.

Every point of $\mathcal K$ on the closed exterior side of
an edge of $H$ is strictly closer to both ends than the side
length. At a seam the pivot disk puts such a point strictly
inside the disk with the side as diameter. On an ordinary side
use [1963 comparison (1)](../matching-junction-locality-1963/theorem.md):
the two opposite matching mates are on the inner side,
diametral to the respective ends and within one of each other,
the other end and the tested point. In particular the unit rays
of $\mathcal K$ at each center are in the open polygon angle.
Every junction lies strictly on the inner side of its own edge.

At each active, list just the unit neighbors from its successor
ray toward its predecessor ray in the polygon angle. The order,
omitting absent entries, is
$$
 \text{earlier active extension},\
 \text{predecessor junction},\
 \text{singles},\
 \text{successor junction},\
 \text{later active extension}.
$$
Earlier and later mean just before or after the mate block
in the cyclic order from this active. Indeed distance along
the unit circle to the predecessor strictly decreases and
to the successor strictly increases. The earlier extension
is at $D$ from the predecessor by the table; the later
extension is at $D$ from the successor. The two junctions
also bound the singles when virtual.

For a tie, in **every** such list containing either end,
erase the entries high to the tested partner. Among the
survivors the end must be first or last, since the partner's
$d$-disk clips this circle by a short arc with strict
inequality between any two retained points. For a predecessor
partner it must be first, for a successor last, by the same
monotonicities. In particular only the first and last singles
per support can matter: all singles there survive for any
partner other than that center. Retain those extremes, counting
a singleton once, for a total $s'\le s$; omitting other singles
weakens the tests.

An active target at $d$ from a site of $H$ or $E$ must
immediately flank its high block within $H$: the mates with
possible extensions, or the supports, respectively. Apply
the acute scan of 1899 with a diameter or unit ray respectively.
The target is acute to this ray by (1), and an intervening
low visible vertex would force it strictly closer than $d$.
For an exterior pin the facing sides, even at tangency, lose
both endpoints as targets at least $d$ by the exterior
comparison. The far chain is in angular order, so the same
argument applies. Use cyclic order inside and the inward
semicircle on a side. At an active pair test both directions.

A controlled selected junction can tie a target only if that
target has a diameter to a support or is high to a controller.
For an $E$–$E$ tie a single must have a bounding junction
farther than $d$ from the other end by strict clipping.
Such a bound must be unselected and, if controlled, the
partner must have a controller as support. Use these tests
in both directions.

## 3. Unsupported sites and a lens for arbitrary insertions

Call a jump **full** if both its legs are unit and both its
junctions selected; **skew** if exactly one leg is unit and
both junctions selected. We will use
$$
     \text{full}\ \Longrightarrow\ \lambda\le1/\sqrt3,
 \qquad \text{skew}\ \Longrightarrow\ \lambda<1/(1+D).       \tag{3}
$$
These are the opposite-junction estimates of 2210 §4 (5)–(6)
and [2228 §3](../two-components-double-star-star-no-cuts-2228/theorem.md)
respectively. In each use the diagonals are $D$, the bases
below one, the legs $1,1$ or $1,\le d$, the junctions on the
inward sides within $d$ of one another, and $D<6/5$.
The arguments require only this quadrilateral and its two
junctions, not the rest of those diameter graphs.

Let $\eta$ be the number of sides with junction both uncontrolled
and unselected (**open** sides), setting $\eta=0$ if $r=0$.
If $\eta>0$, a jump has no marks and at least one missing
junction. Since $e+j\ge10$, there is only one such jump,
$1\le r\le2$, and if $\eta=2$ then $r=1$.

**Pin charge.** All ties touching $I$ cost at most $2i+\eta$.
Indeed by (1) the rays at a pin to its $d$-targets admit an
angular lift of width at most $\pi/2$ (unwrap about one and
compare extremes). Charge at most the two extreme incidences
at each pin, counting a singleton once. An active target cannot
be middle. Here use the local argument of [2169](../no-active-third-distance-mark-2169/theorem.md)
through the three-disk cap, with its numerical hypotheses (1).
A middle active would force a diameter $WX$ in its own
component and a site $Z$ with $WZ=1,\ XZ\ge1$, the three
unit disks at $W,X,Z$ having common intersection of diameter
at most one. If $Z$ is not in the other component, a diameter
of that component lies in the cap. Otherwise two marks across
components meet at $Z$, impossible since all possible such
marks form a matching. This is the only step where that proof
used a third component.

Suppose $YT=d$ with $Y\in I$ and $T$ another isolate. The
$d$-disk at $Y$ contains every site, strictly exposing $T$.
The vertices of $H$ stay strict, so $T$ inserts on the outer
side of a unique edge $ab$. (Here $i>0$, so $r>0$.) It must be
an open side. Otherwise
take $O$ the pivot at a seam or the junction at an ordinary
side. Then $Oa=Ob=l\ge1$, $OT\le1$, by §2 for a virtual
controlled junction and directly for a selected one. The
segment $OT$ crosses $ab$ strictly: $O$ lies on the inner
side and $a,b$ remain strict vertices when $O$ is adjoined
by their diameter disks. With $O$ as origin write
$T=\alpha a+\beta b$ with $\alpha,\beta>0$, $\alpha+\beta>1$.
The inequalities
$$
  2Y\cdot a,\ 2Y\cdot b\ge |Y|^2+l^2-d^2>0
  \quad\Longrightarrow\quad YT^2<OT^2-l^2+d^2\le d^2
$$
are contradictory.

If $\eta=1$, an $I$–$I$ tie is impossible: both insertions
would be on the same side and within strictly less than its
length of both ends. Their separation is strictly below that
length by the same-side half-lens bound (in the midpoint frame,
bound the vertical difference by the larger height and the
horizontal difference by the distance from that projection to
the farther end). An $E$ single target needs a bounding junction
beyond $d$ from $Y$ by §2. Only the open side can supply it,
but that would put its support at one of the insertion ends,
both strictly closer by §2. Thus the only possible $E$ target
is a selected uncontrolled junction on the opposite side of
that jump. A target shared by two pins is extreme at each:
its $d$-ray is at an endpoint of the short arc cut out on one
pin's $d$-circle by the other's $d$-disk, which contains all
the targets. At most one middle pair therefore needs a charge.
For $\eta=2$ we have $i\le1$. At one pin there are at most two
$E$ targets: among three such targets, [1908](../golden-ratio-middle-contact-1908/theorem.md)
would require a unit support of the middle one at diameter
from an extreme, impossible since both extremes are isolates.
This proves the charge, also when $i=0$.

**Saving the reserve.** Suppose $\eta>0$, the other jump
is full and both missing legs are at $d$. We prove that
no insertion as above is possible, even when **both**
uncontrolled junctions are absent. This extends the
opposite-junction lens of 2232 §3 (4).

Take either open side as the base of length $x$, at
$(\mp x/2,0)$. Subtracting the swapped squared distances
to these ends gives the opposite side of length $y$ at
$(\mp y/2,h)$ with
$$
       xy=p+\delta,\quad h=F_d(x-y),\quad
                   F_c(v)=\sqrt{c^2-v^2/4}.
$$
The target $T=(t,-k)$ has $k>0,\ v=|t|<x/2$ by §2.
From the opposite unit disks $k\le F_1(y+2v)-h$.
Among points within $d$ of both base ends its distance is
maximal at $(0,F_d(x))$. Indeed reflect to nonnegative
height and move up to the boundary. On the right half, on
the circle about the left end $a$, the scalar product
$(Y-a)\cdot(T-a)$ increases with horizontal coordinate
since $t+x/2>0$ and the ordinate decreases. Reverse on
the other half. Therefore
$$
       YT^2\le v^2+\big(F_d(x)+F_1(y+2v)-h\big)^2 .
$$
The derivative of the right side is
$$
         -y-(F_d(x)-h)(2v+y)/F_1(y+2v)<0.
$$
Indeed if $h>F_d(x)$ their difference is at most
$xy/[2(h+F_d(x))]$, and $h,F_d(x)\ge\sqrt3d/2$,
$F_1(y+2v)\ge h$, $2v+y\le2d$ bound the correction by
$2y/3$. These inequalities hold back to $v=0$.
Consequently
$$
 YT\le F_d(x)+F_1(y)-F_d(x-y)
        \le d-\frac{xy}{4d}+\frac{\delta}{\sqrt3d}<d.        \tag{4}
$$
For the second inequality expand $F_d$ about zero. Its
nonconstant even coefficients are negative, and
$x^{2j}+y^{2j}\ge(x-y)^{2j}$ for $j\ge1$; retain the
quadratic term and rationalize $F_1(y)-F_d(y)$.
The strict sign uses $4\delta/\sqrt3<p+\delta$ from (3).

Thus in this case pay **one** of the two missing-leg ties
from the unused reserve $\eta$ and omit it from the counted
pairs. Whenever $\eta>0$ and the other jump is full, the
counted set can now be required not to contain both missing
legs. This is not an assertion that they cannot both occur.

## 4. Common conflicts and local hinge readings

The remaining counted pairs have both ends in $H\cup E$.
A conflict forbids taking **all** the listed ties.

* Among three tie targets at a site of $H$ or $E$, the
  angular middle cannot be active: the rays are acute to
  a diameter or unit ray, respectively, and 1899 forbids
  any farther target on that same side after a visible
  active at $d$. A forward-ray active at $d$ would not be
  strictly exposed. Thus by 1908 the triple must have both
  types of targets and some $E$ target must have **every**
  support among the mates of its active targets.
* Two disjoint $E$ ties must cross in the cyclic order of
  the boundary of $\mathcal K$, since all $E$ pairs are
  within $d$ and the boundary is strictly convex. If an
  $E$ pin ties two $E$ targets sharing a support $W$ not
  supporting the pin, all the pin's supports must be mates
  of $W$. Indeed its ray at $W$ bisects the short unit arc
  between the targets: all three rays are acute to a mate
  ray by the diameter bound. The intervening unit point lies
  in $\mathcal K$ and the pin lies strictly between it and
  $W$. Any nonmate support would have both ends of this
  segment in its unit disk, impossible by strict convexity.
* In the presence of a skew jump there are no ties of the
  counted set at a seam junction. By §2 the partner must be
  high to its pivot: for an active partner the only possible
  flanks are within one of both supports, by the table.
  Neither is a mate of the pivot. Thus the pivot distance
  is one, and the seam-frame calculation [2228 §3 (4)](../two-components-double-star-star-no-cuts-2228/theorem.md)
  gives $\lambda\ge1/(1+D)$, contradicting (3).

Use local readings
$$
\begin{array}{c|cccccccc}
 &T&S&O&R&M&N&X&Y\\ \hline
 \text{both}&P&Q&U&V&F&B&A&C\\
 \text{both}&V&U&Q&P&C&A&B&F\\
 0&F&C&B&A&P&U&V&Q\\
 0&A&B&C&F&Q&V&U&P\\
 1&B&A&F&C&U&P&Q&V\\
 1&C&F&A&B&V&Q&P&U
\end{array}
$$
Each tag uses four rows, with cyclic order $M,T,S,X,N,O,R,Y$
up to reversal. Write $J,J',K,L$ for junctions at $TS,OR,MT,NO$.
Here $TO=OS=SR=MN=XY=D$; $TR,OM,TN,SY,RX$ are possible units;
$SM,NS,NR,TX,OX$ are low. In the following tie tests any
junction used as a site must be selected.

1. If $L$ is selected the only possible $E$ target at $d$
   from $J$ is $L$. If $OM=1$ there is no such target.
   As in 2232 §2 and 2339 §4 the target must be supported
   at $O$. From $OS$ toward $OT$ through angle $\alpha$,
   the $O$ arc starts at a positive angle and contains the
   direction $OT$ strictly inside. Indeed the $R$ disk
   imposes the starting angle
   $\arcsin(OR/2)-\arcsin(OR/(2D))>0$, and the unit step
   toward terminal $T$ is strict in the other disks by
   convexity except at $S$, where its squared distance is
   at most $\sigma^2+1/D<1$. Distance to $J$ increases with
   angular separation from the bisector at $\alpha/2$.
   The far end $L$ is therefore strictly farthest. When
   $OM=1$, $M$ lies later still by the extension order
   and $MJ\le d$ since $J$ has only its stated supports.
2. If $TR<1$ and $J,J'$ are selected, forbid an $S$-single
   tying both $T,X$. This is [2225 §4, test 4](../two-components-hinge-star-one-jump-2225/theorem.md).
   Its $P,Q,U,V,X_f$ are $T,S,O,R,X$. The proof uses the
   three-edge hinge with $TR\le d$, $JJ'\le d$ and the
   adjacent site seeing $T,S,O$ within $d$ and $R$ within
   one. Here $X$ is active, not a cut endpoint; these are
   exactly its required distances. In particular the case
   $RX=1$ uses the ray $RX$ past $RS$ toward $RO$ in the
   polygon angle, ordered relative to $RJ'$ by the disk at
   $O$ and $OX\le d$. The scale inequalities there use
   $D<6/5$, $D+1>2(TS)^2+\delta$ and the hinge arc room
   of [2206 §2 (3)](../two-components-hinge-star-both-jumps-2206/theorem.md),
   all valid here. Both orientations are in the table.
3. When the $MT,NO$ jump is full, forbid $MJ=SK=d$.
   This is 2210 §4, paired flanks, with $M,T,S$ consecutive,
   $MO=1,\ MS\le d$, seam pivot $O$, and the full-jump
   ratio in (3). Its equal-span step alone will also be
   used in §6 when only one ordinary junction is present.

## 5. Tight pivots and shifted singles

Call a pivot $O$ of a local row **tight** if an $O$-single
ties both $R,N$. We need two consequences.

* If $TN<1$, tightness forces $\lambda>3/4$.
* If either jump is full, tightness requires $TR=TN=1$,
  and the two pivots of a path cannot both be tight.

For the first assertion we adapt the tight-pivot argument
of 2339 §5 to (1). Put $a=OR,\ y=ON$ and
$$
 b_s=\arcsin\frac{s^2+\delta}{2s},\qquad
 c_s=\arcsin\frac{s^2+D^2-l_s^2}{2Ds},\qquad
               l_a=TR,\quad l_y=TN .
$$
These are two indexed readings even if the spans agree.
Both $OT$ and the unit ray of the single are inside $RON$.
Splitting that angle at each ray by the cosine law gives
$(b_a-c_a)+(b_y-c_y)=0$. If $TN\le d$ then
$$
 c_y-b_y\ge\sin c_y-\sin b_y
       \ge\frac{p-\sigma(y^2+\delta)}{2Dy}
       \ge\frac{\sigma}{2d}.
$$
If $\lambda\le.75$, positivity of $b_a-c_a$ and $TR\le1$
require $a^2>(1-.75D)(D+1)>.33>\delta$ by (1).
Hence $\sin b_a\le1/(2d)$ by monotonicity up to $d$,
so $\cos b_a>.8$. The function
$(\sigma s^2+D\delta-p)/s$ increases up to $d$. Therefore
$$
 b_a-c_a\le\frac{\sin b_a-\sin c_a}{.8}
     \le \frac{\delta-D\sigma}{1.6 Dd}
     \le \frac{(.75-.25D)\sigma}{1.6 Dd}<\frac{\sigma}{2d},
$$
a contradiction. Interchanging $a,y$ gives the same conclusion
if $TR<1$.

Now suppose a jump is full. By (3) both leg readings $l_s$
must be one at a tight pivot, and
$$
 \sin b_s-\sin c_s=\frac{\sigma}{2D}\left(s-\frac{c}{s}\right),
 \qquad c=(D+1)(1-D\lambda)>.748 .
$$
The lower bound follows from $(D+1)(1-D/\sqrt3)$ decreasing
up to $1.12$. A negative angular difference is bounded above
by the displayed sine difference. A positive one requires
$s^2>c>\delta$, so is at most $\sigma(1-.748)/(1.6D)$
by the cosine bound above. Since
$.70-.748/.70+(1-.748)/.8<0$, neither span can be at most
$.70$. If both pivots of one path were tight, both seam
spans would exceed $.70$ and $TR=1$. But for
$\alpha=\angle SOT,\ \beta=\angle OSR$,
$$
           p=D^2-TR^2
             =2(TS)(OR)\cos((\alpha+\beta)/2)>.49.
$$
The identity follows by expanding $TR^2$ in the frame
$S=(0,0),O=(D,0),T=D(1-\cos\alpha,\sin\alpha)$,
$R=D(\cos\beta,\sin\beta)$, and $\alpha,\beta<\pi/3$
since the seam spans are below one. This contradicts (1).

**Shifts.** On a jump side a shift is a single supported by
one end and tying the other. Use $FP,UB$ as representative
sides, $FU,PB$ as the legs. The comparisons that follow also
apply to the second jump by substituting $(V,C,A,Q)$ for
$(F,P,U,B)$, and permit exchanging bases or reversing both
horizontal orientations. Set $x=FP,\ y=UB$. Use coordinates
$F,P=(\mp x/2,0)$ with $U,B$ above the axis.

If both legs are unit, **two shifts supported at the ends
of the same leg cannot tie one another**. If neither leg
is unit and a pivot incident to this jump is tight (that
is, $ON$ is one of its two sides), **a shift cannot tie
the opposite selected junction** in either situation:
both legs tie, or one leg ties and both shifts at opposite
supports on that same base tie the junction.

Here are the calculations, retaining the wider range (1)
in the shifted comparisons of 2339 §5. For equal legs $b=1$
or $d$, subtraction gives
$$
 U,B=(\mp y/2,h),\quad xy=D^2-b^2,\quad
 h^2=b^2-(x-y)^2/4.
$$
The shift supported at $F$ is $W=(\delta/(2x),H_x)$, with
$H_s=\sqrt{1-(s+\delta/s)^2/4}$, from the two distances
and the inward angle property. For $P$ reverse the horizontal
sign. A shift at $U$ is $(\delta/(2y),h-H_y)$.

For $b=1$ denote this last shift by $Z$. Grouping
$H_s^2+\delta^2/(4s^2)=1-s^2/4-\delta/2$ gives
$$
 \begin{aligned}
 WZ^2-d^2
 &=1+h^2-(x^2+y^2)/4-\delta^2/(2xy)+2H_xH_y-2h(H_x+H_y)\\
 &=2(h-H_x)(h-H_y)-p/2-\delta^2/(2p).
 \end{aligned}
$$
Here $h>\sqrt3/2$ and $H_s>.77$, since
$s+\delta/s\le x+y<1+p$. Also $h^2-H_s^2\le p$, and at
least one difference is positive since the larger span
exceeds $|x-y|$. Thus the product is nonpositive or twice
the product is below $2p^2/(1.63)^2<p/2$, proving strict
separation below $d$.

For $b=d$ take instead the junction $Z=(0,h-G_y)$ with
$G_y=\sqrt{1-y^2/4}$. Expanding again gives
$$
 WZ^2-d^2=2(h-H_x)(h-G_y)+\delta-p/2.
$$
Now $h\ge\sqrt3 d/2>.7$, $H_x>.65$ from
$x+\delta/x\le x+y<1+p+\delta$, and $G_y>\sqrt3/2$.
The differences of squares
$$
 h^2-H_x^2=p/2-y^2/4+\delta^2/(4x^2),\qquad
 h^2-G_y^2=(p-\delta)/2-x^2/4
$$
belong to $(-1/4,p/2]$. Both height sums exceed one, so
a negative product of height differences has magnitude
below $p/8$. Thus $WZ=d$ requires $\delta<3p/4$, excluded
by the tight pivot on this unmarked jump.

Finally if both shifts on $FP$ tie the opposite junction,
symmetry of their coordinates places it at $Z=(0,k)$.
Even before assuming equal legs this forces them equal:
write $U=(-a,u),B=(b,v)$ with $u,v>0$,
$2xa=D^2-FU^2\ge p,\ 2xb=D^2-PB^2\ge p$ and $a+b\le y<1$.
Otherwise reflect so $a<b$. Then
$u^2-v^2=(b-a)(x+a+b)$ by the diagonals. Subtracting the
two unit equations at $Z$ gives $2k/x=(u+v)/(x+a+b)>0$.
Hence $k<u$ and $u-k=\sqrt{1-a^2}>\sqrt3/2$. But
$p=UP^2-UZ^2=xa+x^2/4+k(2u-k)\le2xa$ yields
$$
 \frac{\sqrt3/2}{1+x}<\frac{2k}{x}
  \le\frac{2a-x/2}{2u-k}<\frac{1-x/2}{\sqrt3},
$$
impossible since $(2-x)(1+x)\le9/4<3$. Equal projections
give equal heights and legs. If one leg ties, both do,
reducing to the preceding case.

## 6. Reflection forced by seam ties

For this section use tag 0. For tag 1 first relabel
$P,Q,A,B,U,V,C,F$ by the original letters
$V,U,B,A,Q,P,F,C$ respectively. This reverses the cycle
and gives exactly tag 0.

Suppose **all six marks** are present and
$$
                  FJ(PQ)=PJ(CF)=d.                           \tag{5}
$$
We prove that if either $AU$ or $BV$ ties, none of
$$
                 BQ,\quad CU,\quad QJ(FP),\quad CJ(FP)       \tag{6}
$$
can tie. For the last two entries $J(FP)$ must be selected.

Write $x=FP,\ y=BU$, so $xy=p$. The quadrilateral $FPBU$
is an isosceles trapezoid by the swapped distances, and
reflection in the perpendicular bisector of $FP$ already
exchanges $F,P$ and $B,U$. To extend this reflection put
$s=PQ$, $H=\sqrt{D^2-s^2/4}$, $h=\sqrt{1-s^2/4}$.
The angle between $UF$ and the seam bisector toward $J(PQ)$ is
$$
 v=\omega+\arcsin(s/(2D)),\qquad
              \cos\omega=(D^2+1-x^2)/(2D),
$$
since $UP$ lies between $UF,UQ$. As $UJ(PQ)=H-h$,
the first equality in (5) gives
$$
          \lambda=\Lambda(s)=\frac{2\cos v-H+h}{H+h}.
$$
The second gives the same formula with $CF$ for $s$ and
the **same** $x$, using $B$ instead of $U$. Throughout the
interval between the two spans the angle $v$ is acute:
it increases and is acute at both ends by $\lambda>0$.
Thus $\cos v<H/D$ and $\Lambda(s)<1/D$, the latter by
$H>h,\ D>1$. Differentiating at fixed $D,x$,
$$
 H(H+h)\Lambda'(s)
    =-\sin v+\frac{s(1+\Lambda)}4+
                  \frac{sH(\Lambda-1)}{4h}
    \le -\sin v+s\Lambda/2<0
$$
since $\sin v>s/(2D)$. Hence $PQ=CF$.
The reflection takes $Q$ to $C$ by $UQ=BC=D$ and the new
equality, then $V$ to $A$ by $QV=CA=D,\ PV=FA=1$.
The branches are fixed by opposite orientations of
$P,U,Q$ and $F,B,C$, then $P,Q,V$ and $F,C,A$.

Consequently $Q,A,V,C$ form a rectangle: $QC,AV$ are
parallel unit segments with midpoints on the reflection
axis. Put $q=\sqrt p$. In suitable coordinates
$$
 \begin{aligned}
 Q&=(0,0),\quad A=(q,0),\quad V=(q,1),\quad C=(0,1),\\
 U&=(R,(1+y)/2),\quad B=(R,(1-y)/2),\\
 P&=(q-S,(1-x)/2),\quad F=(q-S,(1+x)/2).
 \end{aligned}
$$
The strict order gives $R>q,\ S>q$ by the lines $AV,QC$;
$U,B$ and $F,P$ are ordered as displayed on their verticals.
Now
$$
 R^2=1+p-(1+y)^2/4,\qquad S^2=1-(1+x)^2/4.
$$
If $AU=d$ or $BV=d$, both tie by reflection. Subtracting
from $QU^2$ gives $R=q(1+\lambda/2)$. If also $CU=d$ or
$BQ=d$, similarly $y=p+\delta$. Inserting these into
the equation for $R^2$ gives
$$
               3=(2+6\lambda+\lambda^2)p+(1+\lambda)^2p^2,
$$
impossible since $9p+4p^2<3$.

If $QJ(FP)$ or $CJ(FP)$ ties, (5) and the equal-span
step of 2210 §4 give $s=x$ at $P$ or $F$ respectively.
Indeed the two unit junction rays at the common endpoint
have separation $0<\psi<\pi/3$ since the two isolates
are within $d$. Both spans $w$ obey
$\delta=4w\sin(\psi/2)\sin(\arccos(w/2)-\psi/2)$ by the
unit ray order. The factor after removing $4\sin(\psi/2)$
is $\sin(2\arcsin(w/2)+\psi/2)-\sin(\psi/2)$, strictly
increasing for $0<w<1$.

Thus $x^2=(S-q)^2+(1-x)^2/4$, so $x>1/3$.
If $p\le.2$, $R\le1.5q$ gives $y\ge2\sqrt{1-1.25p}-1>.73$,
contradicting $xy=p$. Otherwise $\lambda<1/D<.92$
by the bisector calculation, so $R<1.46q$ and
$y>2\sqrt{1-1.1316\cdot.255}-1>.686$. Hence $x<.372$.
But $S-q>\sqrt{1-.686^2}-.505>.222$ and
$(1-x)/2>.314$, forcing $s>.38$, again a contradiction.
This proves the obstruction in both tags.

## 7. Exhaustive certificate

Let $M$ count candidate pairs among actives and retained $E$
sites, before the conflicts. By §§2–3
$$
 \begin{aligned}
      \mu(d)&\le 2i+\eta+M,\\
      \mu(1)+\mu(d)-2n-1&\le M+r+\eta-8-j-s'.                \tag{7}
 \end{aligned}
$$
Every distinct candidate absent from the counted set subtracts
one on the right. When §3 omits an actual pair the price comes
from the unused reserve there; all other conflicts hold for
any subset. This is why the lens test can be combined with the
rest without assuming that a missed unit leg is below $d$.

Run **python3 -IB verify.py** with Python 3.10 or later
and compare to [replay.txt](replay.txt). The [checker](verify.py)
uses only integers and rational arithmetic. In each tag:

* Vary all subsets of the six marks and eight junctions with
  $r\ge0$. Encode $0,1,2$ retained singles at each of the
  eight actives as absent, first only, or first and last,
  called $W-,W+$. Every actual population has such a code,
  without a size floor. There are
  $3^8\sum_{k=9}^{14}\binom{14}k=22{,}786{,}353$ codes.
* Each bit position represents a single code in lexicographic
  order at fixed marks and junctions. The support dictionary
  and high lists are exact on the retained sites. Use mutual
  flanks for active pairs and the flanks of a support block
  for active targets of $E$. Apply control, bounding junction,
  seam domination and skew restrictions. No control is
  imposed at an unmarked jump. At either end of a pair each
  unit list supplies two sets of possible blockers:
  the surviving entries on either side of the tested end
  after erasures of high partners as in §2. For a forced extreme replace one
  set by an always-present blocker. The candidate mask is the
  intersection of the two endpoint masks less all codes with
  blockers on both sides of any list.
* The disjoint histogram **bars** starts at the fixed part of
  (7) minus the retained single count, and increases by one
  on each candidate mask. For any positive score $q$, at least
  $q$ distinct deletions are needed. A forbidden group is active
  only where all its candidates survive. The recursion
  **impossible** picks one active group, branches on which
  edge is absent, removes **all** groups containing that edge
  and reduces the requirement by one. Success in every branch
  proves the lower bound on distinct deletions.
* The cyclic order on $E$ in the crossing test follows the
  active order, with the singles then the successor junction
  at each center. Use §4 and the shifted conflicts of §5 first.
  Add the full-jump pivot restrictions of §5, then the paid
  omission of §3, then §6. All tests use the indicated literal
  incidence conditions, including the selected junctions
  wherever required.

Each tag gives 295,551 positive scores of maximum eight.
Before the added pivot restrictions 254 remain, then 142
before the lens and 30 before reflection. No code remains
after reflection. This proves (7) with the required savings,
so $\mu(1)+\mu(d)\le2n+1$ and $\mu(d)\le n$.
$\square$

Local references are at [562c1107](https://github.com/blakestone-x/math/tree/562c110745efe0325df5daffa6c257f293446c1e/Erdos-132-convex-lattice).
This proof requires the absence of cuts and makes no claim for general
diameter graphs or the unrestricted planar problem.
