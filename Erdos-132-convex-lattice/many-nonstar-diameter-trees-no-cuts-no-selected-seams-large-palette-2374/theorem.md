# Many nonstar diameter trees: a third-rank debit beyond ten lengths

Let $\mathcal S$ consist of $n\ge23$ distinct planar sites determining
**more than ten** distinct lengths. Use the three greatest lengths,
normalized as $D>1>d$, and let $\mu$ count unordered pairs. Suppose:

1. The diameter graph, apart from isolates, consists of $k\ge3$ trees,
   **each** of graph diameter at least three edges.
2. No two diameter isolates are at distance one (**no cuts**).
3. No diameter isolate is at distance one from two different diameter
   mates of the same pivot (**no selected seams**).

Call the diameter endpoints **active**, the isolates **inactive**, and
let $i$ be the number of **pins**, inactive sites with no unit partner.

**Theorem.** Put $r=\mu(1)-n$. If $r>0$, then
$$
           \mu(d)\le n-3r-i-2b_{\rm sw},                       \tag{1}
$$
where $b_{\rm sw}\ge0$ counts missing active switch marks in the
**original** diameter order (§1). Thus two distinct lengths each
have multiplicity at most $n$. Hypothesis 3 holds in particular at
minimum separation $m\ge\sqrt{D^2-1/4}-\sqrt3/2$.

The proof uses the shared active-center count from
[2365](../two-nonstar-diameter-trees-no-cuts-no-selected-seams-all-orders-2365/theorem.md).
Here every terminal pivot saves a unit; two adjacent pivot singles
cannot tie across their path; and a jump with both legs marked
and both junctions selected saves **two** in the
supported-site account. This pays for arbitrarily many missing
positions, interior mates and pins. We use local arguments from
the linked proofs, **not** their global assertions outside their
stated hypotheses. This is the larger-palette case only; it does
not address cuts, selected seams, stars or general diameter graphs.

## 1. Original positions, reduced polygon, full jumps

Use
$$
 p=D^2-1,\qquad \sigma=D-1,\qquad \delta=1-d^2,\qquad
 \lambda=\delta/p,\qquad F_c(x)=\sqrt{c^2-x^2/4}.
$$
Say **high** for $D$ or one, **low** for at most $d$, **tie** for
exactly $d$, and **mark** for an active unit pair.

We record explicitly the order conventions of
[1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md)
and 2365 §1. The active polygon is strict by the diameter disk at
a mate. Disjoint diameters cross, by strict diagonal sum. In cyclic
indices of period $a$ (the original active count), lift the oriented
diameters $(x,y)$ with $x<y<x+a$, including all translates. In
lexicographic order the second coordinate never decreases, and
the steps are $(1,0),(0,1),(1,1)$ since every integer appears
in each coordinate. A half-period exchanges coordinates with
the necessary shift. There must be simultaneous steps, called
**jumps**, since otherwise successive diameters share an end
and the graph is connected. Starting just after a jump, the
coordinate ranges in a half-period are disjoint modulo $a$.
A jump starts a new component; there are $k$ in a half-period.

Suppress every strictly intermediate mate in a diameter fan. Such
a mate has degree one by the intervening row or column in the
lift; every nonleaf survives with both extreme mates. Write $u$
for the number suppressed, $H$ for the polygon of the $h=a-u$
retained actives. Each reduced component is a path on at least
four vertices (at least two original nonleaves). Within a path
the single steps now alternate. In path notation $P_0,\ldots,P_{l-1}$
the **seams** of $H$ are $P_tP_{t+2}$, with pivot $P_{t+1}$.
At each jump the two other sides, called **ordinary**, have
form $WN,RS$, with cyclic order $W,N,R,S$ up to reversal,
$WR=NS=D$. Call $WS,NR$ its legs. Each diagonal here is the
terminal edge of one path, with a leaf and a pivot as the two
**terminal centers**. Each terminal center belongs to exactly
one ordinary side, since the terminal edges at the two ends of
each path are disjoint. Thus there are $2k$ terminal pivots.
Suppression merely shortens runs of identical steps, preserving
the jumps and their letters.

In the original polygon marks are possible only on the two
legs of each jump and the unused corner at a switch between
unlike consecutive single steps. Indeed orient an active unit
pair with its row preceding its column. A diameter intervening
between the end of the row and the start of the column would
be disjoint and noncrossing. The two exchange diagonals must
both be diameters by strict diagonal sum. Monotonicity leaves
at most one such intervening entry, giving the switch or jump
positions precisely as in 1964 §2. These positions are distinct:
the row end and column start specify the transition up to the
half-period flip. A reduced path on $l$ vertices has $l-3$
switches. Undoing suppression repeats steps and can change the
**letters** at switches but not their number. Let $b_{\rm leg}$
and $b_{\rm sw}$ be the unused original leg and switch positions,
respectively. Thus with $b=b_{\rm leg}+b_{\rm sw}$ the number of
original marks is
$$
                  e=2k+(h-3k)-b=h-k-b.                       \tag{2}
$$

On either polygon every side and every two-step chord is low:
given a high pair, choose a third component containing neither
end and two disjoint retained diameters in it. Each must cross
the high pair, since a noncrossing unit and diameter would
require two cross-component diameters. This forces at least
two intervening vertices in each direction. Also any two mates
of one pivot are low even before suppression: an external
diameter crosses both spokes, placing the mates on the same
side of its line. In the midpoint frame of that diameter both
project strictly between the ends since both see the ends
within one. From the higher mate the other is strictly closer
than the farther end.

Let $K$ be the intersection of the closed active unit disks;
all inactives belong to it. We use
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
as in 2365 §1: the suppressed constraints are strict throughout
the retained intersection by short-arc clipping of the fan
between its extremes. Each retained center contributes one
positive arc and a junction $J(UV)$ has just its two consecutive
supports $U,V$. The cyclic order follows from rotating normals:
for a point $X$ on the arc at $U$, $U-X$ strictly exposes $U$
among the centers and reverses the arc normal. For the scale
bound needed here take two disjoint diameters from each of
two paths. Consecutive gaps $\xi$ of their projective directions
satisfy $2D\cos(\xi/2)\le D+1$ by adding oriented vectors and
exchanging heads (a cycle would be needed for two more
diameters), and the right side is two across components.
At least two gaps change component, giving
$\arccos((1+1/D)/2)+\arccos(1/D)\le\pi/4$ and $D<1.12$ by
2365 §1. In particular the active bounding-box center is
strict in all disks.

At a seam of span $x$, the pivot and the junction are respectively
$(0,F_D(x))$ and $(0,F_1(x))$ above the ends $(\pm x/2,0)$;
the other branch misses the pivot disk. Their separation is
strictly increasing for $0<x<1$, proving the sufficient condition
on $m$, including equality. Every point within one of both ends
has ordinate at most $F_1(x)$, so is strictly closer to the
junction than to the pivot.

The inactives on $\partial K$, called $E$, consist of $s$ singles
(one active unit partner) and $j$ selected junctions (two).
Only ordinary junctions may be selected. Set $f=2k-j$. No cuts
and (2) give exactly
$$
    n=h+u+s+j+i,\qquad \mu(1)=h-k-b+s+2j,\qquad
    r=k-f-b-u-i.                                             \tag{3}
$$
From now on $r>0$. Call a jump **full** if both legs are marked
and both junctions selected. At jump $g$ let $a_g$ be the
number missing of these four positions, $F$ the number of full
jumps, and $o$ the number of ordinary sides whose junction is
absent and whose jump has **neither** leg marked. Call such
sides open. Then
$$
 F=k-f-b_{\rm leg}+\sum_{a_g>0}(a_g-1)
   \ \ge\ r+u+i+b_{\rm sw}+o.                               \tag{4}
$$
Indeed a jump with $t$ open sides has $a_g=2+t$ when $t>0$.

In particular there is a full jump. Its two bases of spans
$x,y$ give an isosceles trapezoid with $xy=p$ and height
$F_1(x-y)$ by the swapped $D,1$ distances. Its two inward
junctions (outward choices miss the opposite disks) are distinct
inactives, hence by no cuts and
[2210 §4 (5)](../two-diameter-stars-one-occupied-jump-2210/theorem.md)
$$
 d\ge F_1(x)+F_1(y)-F_1(x-y)\ge 1-p/(2\sqrt3).
$$
This uses only those six sites with $0<x,y<1$. Thus as in
2365 §2,
$$
  \lambda\le1/\sqrt3,\quad D+d>2,\quad 0<p<.255,\quad
         d>.86,\qquad D^2<2d^2<1+d^2.                       \tag{5}
$$
For the strict sum use $(D+1)/\sqrt3<3-D$.

## 2. Locality, even with missing marks

We give the local interfaces needed below; all ranks still refer
to $\mathcal S$.

* A point of $K$ in the closed exterior half-plane of any side
  is strictly nearer both ends than the side length. At a seam,
  the pivot disk puts an exterior point strictly inside the
  disk on the seam as diameter. At an ordinary side use
  [1963 comparison (1)](../matching-junction-locality-1963/theorem.md):
  the two opposite ends are on the inner side, at diameter
  distance from the corresponding ends and within one of
  each other, the other end and the tested point. This applies
  also before suppression. In particular the unit rays of $K$
  at a center are strictly inside its polygon angle.
* At a center $W$ read unit partners from the successor ray
  toward the predecessor. As in 2365 §2 the order is earlier
  active extension, predecessor junction, singles, successor
  junction, later active extension, omitting absent entries.
  Indeed the active high block consists of the contiguous mate
  interval and at most the two adjacent marks by the slot
  description. Its earlier extension sees the predecessor at
  $D$, the later one sees the successor at $D$; distances
  on the unit circle to the predecessor strictly decrease
  and to the successor strictly increase. Use $H$ for the
  boundary lists. For original marks and their original
  neighbors use the original order; the ordinary side, its
  junction and the singles at a retained terminal leaf are
  unchanged. For any partner other than $W$, its closed
  $d$-disk clips the unit circle in a short arc; positions
  strictly between two points of this arc have distance $<d$.
* A retained active target at $d$ from another retained active
  or a site of $E$ must immediately flank the corresponding
  high block (mates with possible extensions, or supports)
  in $H$. This is the acute scan of
  [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md)
  as used in 2365 §2. Start at a diameter or unit ray
  respectively, applying (5). All retained actives are visible
  at unit scale: each belongs to a seam, whose junction
  witnesses it since that junction is in $K$ and the pivot
  comparison covers every inactive. For a point outside
  the polygon the far chain is in angular order, and all
  sides facing the point, including tangencies, lose both
  ends by the first comparison. Inside use cyclic order,
  or the inward semicircle on an edge. An intervening low
  visible vertex makes later rays in that acute scan strictly
  shorter; a forward-ray active cannot be interior to the
  starting segment by strict exposure. For active pairs
  we may scan on the **original** polygon using diameter
  visibility, testing both ends.
* An ordinary junction at a jump with **at least one leg
  marked** is strictly closer to an inactive than the larger
  distance from that inactive to the two opposite active
  ends, by 2210 §3 (3). The diagonals have length $D$,
  one leg is unit, the other at most one, and the tested
  site is within one of both supporting centers. This
  applies even if the junction is virtual. We do not use
  this control on unmarked jumps.

Here is the version needed at **every** jump, for partners in
$E$ only. For $WR=NS=D$ as in §1, if the supports of $X\in E$
miss $W,N$, then
$$
                       XJ(RS)<d.                              \tag{6}
$$
We adapt the proof of 1963 Theorem 1 to our order. Put
$Y=J(RS)$, possibly virtual. If $Y$ is exterior to the
convex hull of $H$, adjoining it preserves every vertex
by the diameter disks. The unit edges $YR,YS$ must cross
$NS,WR$ respectively: otherwise strict diagonal sum would
require more than $D+1$, impossible with one diagonal
touching $Y\in K$. Hence $Y$ inserts between $W,N$.
In particular $YW,YN<WN$. The same exterior comparison
(1) of 1963 holds on the inserted sides: on $YW$ use
witnesses $S,R$ respectively, on $YN$ use $R,S$, with the
witness distance at $Y$ now one. Thus from $X$ all rays
of length at least $d$ are still on the angularly ordered
far chain. If $XY\ge d$, scan from a nearest-in-angle
unit support of $X$ toward $Y$; the angle is acute since
the support is within one of $Y$. One of $W,N$ must
intervene, a low visible vertex, impossible by 1899.
Here $X=Y$ is harmless, and a forward ray cannot
contain both high-range vertices by the far-chain property.
The seam witnesses remain valid even for the enlarged
set: $Y$ is within one of each pivot and both seam ends.

If $Y$ is in the hull, it stays in the hull upon deleting
the supports of $X$. Indeed if a support is $R$ or $S$,
the deleted patch lies in the triangle or quadrilateral
of the one or two consecutive supports and their outside
neighbors, all within two polygon steps of that support.
They are within $d$ of it by §1, whereas $Y$ is at one.
Otherwise all four vertices $W,N,R,S$ remain. If $Y$
were outside their quadrilateral, the same two crossings
would place it in the open exterior half-plane of $WN$,
impossible. This proves the hull assertion. The remaining
vertices are within $d$ of $X$, and $Y$ is not active, so
strict convexity proves (6).

## 3. Shared slots and the permanent debit at a terminal pivot

Count first active-active and active-$E$ ties. We show their
total is at most
$$
                       h+s+b-2k+4u.                           \tag{7}
$$

For active-active ties use the **original** order. As in the local proof of
2365 §3, if the adjacent high partner toward the mate block is a
diameter at both ends, the pair occupies an unused original
mark slot (the last row and first column differ by one in
both coordinates, simultaneously or via the other corner).
This costs at most $b$. Otherwise, for the tied pair $YX$,
say $XW=1$ with $Y$ immediately before $W$ after a possible
reflection. Then $X$ is the later extension at $W$, since
the earlier one sees $Y$ at $D$. For every mate $T$ of $W$
the cyclic order is $Y,W,T,X$. Hence
$$
                   YT+WX>YX+WT=d+D>2.
$$
So $YT=D$ for every such $T$. Thus $W$ is a leaf, since
two common mates give a cycle, and $WY$ lies in a fan.
Charge this fallback to one such $W$.

If suppressed, $W$ has at most two fallback charges, one
per neighbor from the corresponding extension. If retained,
it is a terminal leaf; $WY$ is its fan side in the original
order and $X$ its extension across the jump. At most one
charge is possible there and only with **no singles and
no selected ordinary junction** there. Indeed any such entry
preceding $X$ sees $Y$ within $d$ by no selected seams (or
strictness of the suppressed disk), forcing $YX<d$ by unit
monotonicity. This applies also when $Y$ was suppressed.

For retained-active to $E$ ties use $H$. A single at $W$
can tie only the two neighbors of $W$, at most once each
over its single list by monotonicity. A selected junction
can tie only an outside neighbor at one of its ends.
Charge that end: its single list must be empty, since
a single would be farther from this neighbor than the
junction yet within $d$. A center has at most one such
ordinary side and cannot also take the fallback charge.

So each retained $W$ with $s_W$ singles costs at most
$1+s_W$, one if empty and at most two otherwise. For the
remaining ties from $E$ to a suppressed mate $M$ in the
fan with extremes $L,R$, one of $L,R$ must support the
$E$ site. Otherwise its $d$-disk clips the $D$-arc between
$L,R$ strictly inside. For support $L$, only its first
suppressed neighbor toward $R$ can tie: that neighbor
and $R$ are both low to the site (the former is suppressed
and no seam is selected), putting any further intermediate
mate strictly inside. The first neighbor can tie only one
such site by strict unit monotonicity at $L$. Reflect for
$R$. This costs at most $2u$ more, in addition to the
$2u$ fallback allowance at suppressed owners.

**Terminal-pivot lemma.** Every retained terminal pivot
saves at least one of its $1+s_W$ slots, without any
mark or occupancy requirement at its jump.

Read the reduced path from its end as $A,B,C,P,\ldots$,
so $B$ is the terminal pivot with neighbors $P,S$ in $H$;
$BS$ is ordinary opposite $AN$, with $AB=NS=D$. Put
$a=BP,\ y=BS,\ l_a=AP,\ l_y=AS$. Both $l$ readings are
at most one, since the graph is a forest and $S$ belongs
to another component. For $z=a,y$ write
$$
 b_z=\arcsin\frac{z^2+\delta}{2z},\qquad
 c_z=\arcsin\frac{z^2+D^2-l_z^2}{2Dz}.
$$
Use $b_z$ only if the corresponding unit ray has a tie
to that neighbor, hence a valid argument. As in 2365 §4,
$$
 \sin b_z-\sin c_z\le \frac{\sigma}{2D}(z-c/z),\qquad
 c=(D+1)(1-D\lambda)>.748.                                   \tag{8}
$$
The bound follows from (5) at $D=1.12$. A positive
difference requires $z^2>c>\delta$ and then
$\sin b_z\le1/(2d)<.6$ by monotonicity up to $d$.
Thus $b_z-c_z\le .252\sigma/(1.6D)$, using $\cos b_z>.8$
when positive. A nonpositive difference is bounded above
by its sine difference.

With any singles, saturation requires one single tying
both neighbors. Split the angle $PBS$ at this unit ray
and at $BA$ in turn. Both rays are strictly interior,
the former by §2 and the latter by strict convexity.
The cosine law gives
$$
                      (b_a-c_a)+(b_y-c_y)=0.
$$
Neither span can be $\le.70$, since
$.70-.748/.70+.252/.8<0$ in (8). Both now exceed
$\sqrt\delta$, so both angles from the single ray to
the neighbors have cosine $\le1/(2d)<.6$. These angles
are on opposite sides and their sum is the polygon angle
$<\pi$. Hence
$$
 PS^2=(a-y)^2+4ay\sin^2(\angle PBS/2)>
                  4(.70)^2(.8)^2>1,
$$
impossible across components.

With no singles, a fallback cannot be paid at a pivot.
If the unique ordinary junction at $B$ is absent there is
nothing else to pay. If present, a charge would require
$PJ(BS)=d$. Its ray is strictly inside the same angle
by §2 (the angle fact holds even for a virtual junction).
The same splitting now gives
$$
                (b_a-c_a)+(\arcsin(y/2)-c_y)=0.
$$
The second term is at most its sine difference
$\le-\sigma(D+1-y^2)/(2Dy)\le-\sigma/2$, contradicting
the positive bound after (8). This proves the lemma.
The $2k$ distinct pivot savings prove (7).

## 4. Supported ties stay on one jump

A single can tie an $E$ partner only if one bounding
junction of its arc is **farther** than $d$ from the
partner, by short-arc clipping. A selected junction
cannot do this. At a seam the pivot must support the
partner by the pivot comparison. At an ordinary side
some opposite end must support it by (6), including for
an unmarked jump.

If the tie touches a selected junction, (6) places
the other end at the opposite side of the same jump,
meaning at a single supported by one of those centers
or at the opposite junction. Distinct ordinary sides
have disjoint ends. For two singles the same localization
holds if either can use an ordinary bound beyond $d$.
The only remaining possibility would require a far seam
bound in both directions, hence singles at two adjacent
nonleaves $B,C$ of one reduced path $A,B,C,P$ (four
consecutive vertices).

This last possibility is impossible. Put $B=(0,0)$,
$C=(D,0)$,
$$
 A=D(\cos\alpha,\sin\alpha),\qquad
 P=D(1-\cos\beta,\sin\beta),
 \qquad 0<\alpha,\beta<\pi/3,
$$
using crossing of $AB,CP$ and the low seams $AC,BP$.
The singles at $B,C$ are respectively
$X=(\cos v,\sin v)$ and $Y=(D-\cos w,\sin w)$.
Here $0<v,w<\pi/3$. Indeed $XC\le d$ gives
$\cos v\ge(D^2+\delta)/(2D)>1/2$ using the principal
angle. Also $XP\le1$ implies
$\sin(v+\beta/2)\ge D\sin(\beta/2)>\sin(\beta/2)$,
so $v>0$; reflect for $w$.

The required far bound for $Y$ is $J(AC)$, displaced
from $B$ toward the midpoint of $AC$ by
$\eta=F_D(AC)-F_1(AC)<2\sigma/\sqrt3$
(by differentiating in the radius). Therefore
$XJ(AC)>d$ would imply
$$
 \cos(v-\alpha/2)<\frac{\delta+\eta^2}{2\eta}
 =\lambda\frac{F_D(AC)+F_1(AC)}2+\frac\eta2
 <\frac{1.06+.12}{\sqrt3}<1/\sqrt2 .
$$
Since $v-\alpha/2>-\pi/6$, this gives $v>\pi/4$.
Using $YJ(BP)>d$ gives $w>\pi/4$ as well. The two
horizontal coordinates then differ by less than $.415$,
the vertical ones by less than $.16$, contradicting
$XY=d>.86$.

It follows that every tie within $E$ belongs to just
one jump, across its two shores. On a shore include
the singles of its two centers and the junction only
if selected. No center belongs to two jumps.

**Common-support lemma.** An $E$ site $X$ cannot tie
two distinct $E$ sites $U,V$ with a common support $W$.
Indeed write $2\theta=\angle UWV$, so $UV\le d<1$ gives
$0<\theta<\pi/6$. All three rays from $W$ are acute to
a diameter mate ray since all three sites lie in $K$;
their directions lie in the same open semicircle.
The equal distances force the inner bisector, not the
opposite direction. With $z=WX$ this gives
$$
                      \delta=2z\cos\theta-z^2.
$$
If $z=1$ the right side exceeds $\sqrt3-1$, impossible
by (5). Otherwise $z\le d$. The unit point on the
bisector belongs to $K$ by clipping between $U,V$.
Thus $X$ is strictly between $W$ and this point.
Every support of $X$ must be a diameter mate of $W$:
otherwise the two ends of that segment lie in the unit
disk at the support, contradicting strict convexity.
In particular $z\ge\sigma$. By concavity on $[\sigma,1]$,
$$
 \delta>\min\{\sigma(\sqrt3-\sigma),\sqrt3-1\}>p/\sqrt3,
$$
using $\sigma<.12$, again impossible.

## 5. Three charges at a jump, one when full

First note that a pivot single facing a partner on the
opposite shore of its jump has only the ordinary side as
a possible far bound: its seam pivot is the next path
vertex, not the opposed terminal leaf or a member of
the other component. Thus it can tie only if the ordinary
junction is absent, and then only the extreme single
toward that missing junction can tie. Indeed the other
bound is within $d$ and any later single toward the
missing end is also within $d$ of the partner, so would
block a nonextreme tie. For singles across different
components the same assertion holds at **both** ends.

* Neither junction selected. For the matched center pairs
  $WR,NS$, each has a pivot, so there is only one possible
  pivot single per pair. By the common-support lemma that
  single can tie at most one single at the opposite center.
  For the other two center pairs $WS,NR$, each has at most
  one tie by the different-component rule. They cannot both
  have ties: the four singles are in cyclic center order on
  the strictly convex boundary of $K$, and two disjoint
  noncrossing ties would require diagonals of sum $>2d$
  among inactives. This gives at most three.
* Only $J(WN)$ selected, up to exchange. A single supported
  at $W$ can tie across the jump only via its seam; this
  requires $W$ a leaf and the opposing single supported at
  its pivot $R$. Reflect for $N,S$. Consider all ties
  involving singles at $R$. If $R$ is a leaf, they can
  go only to $J(WN)$, at most once by common support at
  $R$. If $R$ is a pivot, only its one ordinary extreme
  can tie, and its possible partners (the junction and
  $W$-singles) share $W$. Again at most one. The same holds
  for $S$, giving at most two.
* Both selected. There is no single-single tie: the
  ordinary bounds are protected at both ends and §4
  excludes the two-seam option. A junction-junction tie
  excludes every further tie by the common-support lemma.
  Without it, only leaf singles can tie across the jump,
  each to the opposite junction, and at most once per leaf
  by common support there. There are just two leaves.

At a **full** jump even these single-junction ties are
impossible. Write
$$
 W=(-x/2,0),\ N=(x/2,0),\ R=(y/2,h_0),\ S=(-y/2,h_0),
 \qquad h_0=F_1(x-y).
$$
Then $J(RS)=(0,\kappa)$ with $\kappa=h_0-F_1(y)$, and
$J(WN)=(0,F_1(x))$. A $W$-single is
$$
 U=(t,H(t)),\qquad H(t)=\sqrt{1-(t+x/2)^2},
$$
where $H(t)>0$ by the interior angle property and $t>0$
by $UN<1=UW$. Put $\sin\theta=t+x/2$ with $0<\theta<\pi/2$,
and $q=(x-y)/2$. Since $WS=1$ and $US\le d<1$,
$\theta<\pi/3+\arcsin q$ by the angle at $W$ from the
vertical. Along this circle from $t=0$ toward $U$ the
derivative of squared distance to $J(RS)$ is
$$
       -x+2\kappa\tan\theta,\qquad
       2\kappa=\frac{x(2y-x)}{2(h_0+F_1(y))}.
$$
It is negative if $\kappa\le0$. Otherwise it suffices to
check the endpoint since the tangent increases. If $q\le0$
(including equality), $\theta<\pi/3$ and
$2\kappa<x/\sqrt3$ since both heights exceed $\sqrt3/2$.
If $q>0$, then $0<q<x/4<1/4$ since $\kappa>0$, and
$$
 \cos\theta>\tfrac12\sqrt{1-q^2}-\tfrac{\sqrt3}2 q
        >\tfrac12-2q,\qquad
 2\kappa<\frac{x(1-4q)}{2\sqrt3}.
$$
Here use $\sqrt{1-q^2}\ge1-q$ and $2y-x=x-4q$.
Again $2\kappa\tan\theta<x$. Thus
$UJ(RS)<J(WN)J(RS)\le d$ by the two actual junctions.
Reflect horizontally or interchange the two bases to treat
any single on either shore. This proves the full-jump bound
of one, and the total inside $E$ is at most
$$
                          3k-2F.                               \tag{9}
$$

## 6. Pin lemma and conclusion

We isolate the pin estimate. Under the graph, no-cut and
no-selected-seam assumptions, with the boundary description
of §1 and the scale (5), all ties touching a pin cost at most
$$
                             3i+2o.                           \tag{10}
$$
Here $o$ counts actual open sides of §1; the lemma itself
does not need the remaining budget in (4).

First every pin sees at most two active ties by
[2169](../no-active-third-distance-mark-2169/theorem.md):
there are at least three nontrivial diameter components
and $\delta\le p$, $D\le\sqrt2d$. This includes suppressed
actives. Write $I$ for the pins and $T$ for the set of
**distinct** $E$ sites tied to at least one pin. We show
$|T|\le2o$.

Take $Y\in I$ and $X\in T$ with $YX=d$. The closed
$d$-disk at $Y$ contains the entire set, so $X$ is strictly
exposed. The vertices of $H$ remain strict, hence $X$
inserts outside one side $ab$ of $H$. This side is open.
Indeed otherwise use as $O$ the pivot of a seam or the
junction at an ordinary side. Then $Oa=Ob=L\ge1$ and
$OX\le1$ by the pivot disk, actual selection (no cuts),
or the marked-leg comparison of §2. As in
[2354 §3](../two-four-vertex-diameter-paths-no-cuts-all-orders-2354/theorem.md),
$O$ is strictly on the inner side of $ab$ and $OX$
crosses $ab$ strictly. The crossing is inside the segment
since neither $a$ nor $b$ can lose strict exposure when
$O,X$ are adjoined, by their diameter disks. With $O$
as origin this gives $X=\alpha a+\beta b$ with
$\alpha,\beta>0$ and $\alpha+\beta>1$. Since
$$
         2Y\cdot a,\ 2Y\cdot b\ge |Y|^2+L^2-d^2>0,
$$
we get $YX^2<OX^2-L^2+d^2\le d^2$, impossible.

Write the open side as $WN$ with opposite $RS$.
The supports of $X$ belong to $\{R,S\}$. Indeed the
insertion ends are too close by §2. A unit edge from
$X$ to an active must cross any disjoint diameter by
strict diagonal sum, since one exchange diagonal touches
$X\in K$. In order $W,X,N,\ldots,R,S,\ldots$ the
diameters $WR,NS$ exclude all other retained centers.
No suppressed center supports a site of $E$.

If $X$ is a single at $R$, its seam bound is strictly
within $d$ of $Y$ by the pivot comparison. Thus $J(RS)$
must be absent and $X$ the extreme single toward it:
any intervening single or actual junction would lie in
the $d$-disk of $Y$ and block the tie by clipping.
Likewise at $S$. Hence per open insertion side we have
only the opposite junction if selected, or at most two
extreme singles if not. This proves $|T|\le2o$ even if
several pins see the same site.

All distances in the actual set $I\cup T$ are at most $d$
by no cuts and inactivity. If any tie among these sites
exists, it is a diameter **of this subset**. Their total
is at most $i+|T|$ by the planar diameter bound (1899,
last paragraph of its proof: crossing and counting the
lifted oriented pairs of active endpoints; zero, one and
two sites are immediate). This bounds all nonactive ties
touching pins, counting each pair only once, regardless
of shared supports. We use no lower ranks of the subset
and need not count its $T$–$T$ pairs as pin ties. Adding
$2i$ proves (10).

Finally (7), (9), (10) and (3) give
$$
 \begin{aligned}
 \mu(d)&\le h+s+b-2k+4u+3k-2F+3i+2o,\\
 \mu(1)+\mu(d)&\le2n+2u+i+2o-2F
             \le2n-2r-i-2b_{\rm sw},
 \end{aligned}
$$
using (4). This is (1). The diameter is rare since its
graph is a forest; if $r\le0$ use the unit distance itself.
$\square$

## Scope and reproduction

The proof is analytic. Run **python3 -IB verify.py** with
assertions and compare [replay.txt](replay.txt) for a diagnostic
of the incidence, restoration, scalar and budget arguments. The
2,784 original diameter words include 4,080 suppressed vertices.
The 1,620 local shore masks keep up to two extreme singles at
each end and test crossing, common support and the full-jump
rule. Their maxima are 3, 2, 2 and 1 for zero, one, two and
two-with-full-legs selected junctions, respectively. The
107,811 population profiles test the symbolic budget separately.
No sample, population cutoff or numerical approximation is used
to infer the theorem. Linked local references are pinned at
[2ec06859](https://github.com/blakestone-x/math/tree/2ec06859cb312464d747887120b3f080126dc7d1/Erdos-132-convex-lattice).
The statement here is restricted to the indicated family;
it is not the unrestricted planar conjecture.
