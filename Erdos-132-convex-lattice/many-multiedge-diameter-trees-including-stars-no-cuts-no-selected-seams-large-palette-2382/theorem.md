# Nontrivial stars among many multiedge diameter trees

Take $n\ge23$ distinct planar sites with more than ten realized
lengths, the largest three normalized to $D>1>d$. Write $\mu$
for unordered-pair multiplicity. Assume the diameter graph apart
from isolates consists of $k\ge3$ trees, each with at least two
edges, of which $a\ge1$ are stars. Assume no two isolates are at
distance one (**no cuts**) and no isolate is at distance one from
two different diameter mates of a common pivot (**no selected
seams**). Let $i$ count isolates without a unit partner.

**Theorem.** If $r=\mu(1)-n>0$, then
$$
                 \mu(d)\le n-2r-(k-a)-b_{\rm sw},              \tag{1}
$$
where $b_{\rm sw}\ge0$ counts unused switch positions on the
original diameter polygon. In particular two different lengths
each have multiplicity at most $n$.

The new issue relative to
[2374](../many-nonstar-diameter-trees-no-cuts-no-selected-seams-large-palette-2374/theorem.md)
is that the pivot of each reduced star is on **two** ordinary
sides. We do not invoke that theorem on these graphs. We give
the changes to the local arguments explicitly, including the
case that all trees are stars. Each shared pivot costs one
terminal saving; we recover the needed budget by ruling out a
double active fallback at an omitted mate, and by counting pin
targets together with their internal ties.

## 1. Setup and local hypotheses

Use the conventions of 2374 §§1–2:
$$
 p=D^2-1,\quad \sigma=D-1,\quad\delta=1-d^2,\quad
 \lambda=\delta/p,\quad F_c(x)=\sqrt{c^2-x^2/4}.
$$
A mark is a unit pair between diameter endpoints (actives),
and a tie a pair at $d$. Suppress the $u$ strictly intermediate
mates in diameter fans. As in
[1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md)
these are leaves, the retained components are paths, and the
original lifted diameter order has $k$ simultaneous steps
(jumps) in a half-period. In our case the paths have at least
three vertices. Exactly the $a$ stars reduce to **forks**,
paths $A,B,C$ with two leaves adjacent to a common pivot $B$.
Write $H$ for the retained active polygon with $h$ vertices.

A jump has ordinary sides $WN,RS$ in cyclic order $W,N,R,S$
up to reversal, diagonals $WR=NS=D$, and legs $WS,NR$.
The diagonals are the terminal edges of the two adjacent
components, one leaf and one pivot each. All other sides of
$H$ are seams between mates of one pivot. There are $2k$
distinct terminal leaves and $2k-a$ distinct terminal pivots.
A fork pivot is on the two ordinary sides facing the two
different neighboring components. No other vertex is on two
ordinary sides. Jumps use distinct unordered component pairs:
they follow the cyclic order of the $k\ge3$ components. In
particular distinct jumps share at most one component and
at most one terminal center, necessarily a fork pivot.

Each diameter endpoint is strictly exposed by its mate's disk.
Disjoint diameters cross by the strict diagonal sum. Every side of $H$ or of the original polygon is below one:
a diameter or unit pair must cross a diameter in a component
containing neither end, by strict diagonal sum. Every two-step
chord is at most one, since a diameter must cross two disjoint
diameters, one from each of two other components. We will use only
this weak two-step upper bound. Two mates of a pivot are below
one by the same-side comparison to an external diameter
as in 2374 §1. Three diameters from different components
have projective gaps at least $2\arccos(1/D)$ by exchanging
oriented heads. Thus $D\le2/\sqrt3<1.155$.

As in [2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md),
the closed active unit disks intersect in a strictly convex
region $K$ with interior (use the bounding-box center);
suppressed constraints are strict. Exactly the retained centers
contribute arcs, in polygon order, with two supports at each
junction $J(UV)$. The boundary isolates $E$ consist of $s$
singles with one support and $j$ selected junctions, necessarily
ordinary. The support order follows by rotating the exposing
normals as in 2374 §1. All distances and populations below
refer to the original sites; the suppression changes no
isolate's actual unit contacts. Let $f=2k-j$. The possible original active marks
are the two legs per jump and the unused corner at each
switch of unlike single steps in the lift. Repeated identical
steps do not alter the number of switches, though the letters may change. To see
the count, orient an active pair with its last row diameter
preceding its first column diameter in the lifted list. A unit
requires both exchange diagonals at $D$ against any intervening
diameter. As in 1964 §2 this allows no intervening entry (a jump),
or just the other corner (a switch), with the two slots of a jump
read by orientation and the switch read once up to the period.
A path on $l$ retained vertices contributes $l-3$ switches, including
zero for a fork. So for $b=b_{\rm leg}+b_{\rm sw}$ missing
original leg and switch positions we have, by no cuts,
$$
 n=h+u+s+j+i,\quad \mu(1)=h-k-b+s+2j,\quad
                   r=k-f-b-u-i.                              \tag{2}
$$
For the rest of the proof $r>0$. Since $f+b_{\rm leg}<k$,
some jump is full (both legs marked and both junctions
selected). On this jump the two junctions are distinct
isolates within $d$, and the isosceles trapezoid estimate
[2210 §4 (5)](../two-diameter-stars-one-occupied-jump-2210/theorem.md)
applies to the low bases $x,y$: $xy=p$, and the inward
junctions have mutual distance
$F_1(x)+F_1(y)-F_1(x-y)\ge1-p/(2\sqrt3)$. The outward
choices miss the opposite disks. Thus
$$
 \lambda\le1/\sqrt3,\quad p\le1/3,\quad d>.89,\quad
        D+d>2,\qquad D^2<2d^2<1+d^2.                         \tag{3}
$$
Here $d^2\ge1-1/(3\sqrt3)$ and $(D+1)/\sqrt3<3-D$.

We use the following local statements of 2374 §2 with these
checks. In particular, for a terminal center the unit list
from the successor ray to the predecessor ray has earlier
active extension, predecessor junction, singles, successor
junction, later active extension, omitting absent entries, even when
both junctions are ordinary. Distances to the predecessor
strictly decrease and those to the successor strictly increase
by the polygon angle. For suppressed centers use the original
active order for extensions, without any boundary list.

* Closed exterior comparisons, unit lists, short-arc clipping,
  seam control and marked-leg control depend just on the two
  witnesses at the tested side, unchanged for a fork. Every
  retained center touching a seam is visible at unit scale
  via that junction. The only other centers are fork pivots.
  The radial unit step from a pivot $B$ toward its retained
  leaf $A$ witnesses $B$: at any other active its squared
  distance is at most
  $(1-1/D)D^2+1/D-(1-1/D)D=\sigma^2+1/D<1$
  by $AB=D$ and the unique mate of $A$. All isolates and
  virtual junctions are within one by convexity from the two
  ends. Thus the acute scans of
  [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md)
  apply with (3). In particular a tie to a retained active
  from $E$ must immediately flank its supports in $H$, and
  active pairs use mutual flanks in the original order at
  diameter scale.
* For every jump we have the virtual comparison of 2374 (6):
  $XJ(RS)<d$ for $X\in E$ whose supports miss $W,N$.
  In the exterior case $J(RS)$ inserts between $W,N$ by the
  two unit-diameter crossings, and the intervening low
  visible vertex rules out a distance at least $d$, exactly
  as there; the new radial witnesses remain valid. In the
  interior case delete the one or two consecutive supports
  of $X$. If one is $R$ or $S$, the removed patch lies in
  the hull of vertices at most two steps away from that
  support. They are within **one**, enough since $J(RS)$
  is not an active vertex and is at one from the support:
  no convex combination of distinct patch vertices can give
  this junction by strict convexity. Otherwise the four
  jump vertices remain, and the junction must lie in their
  hull by the same crossing test. This leaves the junction
  in the hull after deletion, proving the strict inequality
  by clipping with the $d$-disk about $X$.

## 2. The shared pivot and the omitted mate

Let $L_g$ be the number of leaves at jump $g$ supporting
at least two singles, and $L=\sum_g L_g$. Each retained
leaf occurs at one jump. We claim the ties between actives
or from actives to $E$ total at most
$$
                      h+s+b-(2k-a)-L+3u.                      \tag{4}
$$

The active-pair part of the shared-slot argument in
[2365 §3](../two-nonstar-diameter-trees-no-cuts-no-selected-seams-all-orders-2365/theorem.md)
and 2374 §3 uses only the original mutual flanks, forest
property and $D+d>2$. At most $b$ ties use unused original
marks. For any other tied pair $YX$, take a mark $XW=1$
with $Y$ immediately before $W$, reflecting as necessary.
The extension is the later one at $W$ (the earlier sees
$Y$ at $D$). For every mate $T$ of $W$, the strict diagonal
sum on $Y,W,T,X$ forces $YT+WX>d+D>2$, hence $YT=D$.
Thus $W$ is a leaf and $WY$ a fan side. Charge one such
fallback owner $W$. If retained, it has only one ordinary
side; its single list must be empty and that junction
absent, by unit monotonicity toward $Y$ as in 2374 §3.
There is at most one such fallback per retained leaf.

**An omitted leaf cannot own two fallbacks.** Suppose a
suppressed leaf $M$ at pivot $O$ owns both possible charges,
one per neighboring mate $U,V$. The original unit list
and the extensions' opposite diameters require
$$
       AU=BV=D,\quad AM=BM=1,\quad AV=BU=d.
$$
Here $A,B$ are the two extensions, distinct from $O$.
Indeed an extension at $M$ toward the $U$ side is
diametral to $U$ and its fallback ties $V$; reverse for
the other side. Neither $U$ nor $V$ is suppressed as
each has a second mate. The path $A,U,O,V,B$ has distinct
vertices by acyclicity and the displayed distances; in
particular $AB\le1$.

Put $x=UV<1$, $y=AB\le1$. The two swapped distances give
$$
 U,V=(\mp x/2,0),\quad A,B=(\pm y/2,z),\quad
 xy=p+\delta,\quad z=F_d(x-y)>.73.
$$
Indeed $A,B,O$ lie on the same side of $UV$, since $M$
is the only intervening vertex of the original polygon
on the other side. Thus $O=(0,H)$, $H=F_D(x)$, and
$M=(0,H-D)$ from $AM=BM$. Subtracting $AM^2$ from
$AU^2$ gives
$$
 p=xy/2+2(D-H)(H-z).
$$
Since $D-H=x^2/(4(D+H))$ and
$H^2-z^2=y(2x+y)/4$, we obtain
$$
 \frac{p-\delta}{p+\delta}
  =\frac{x(2x+y)}{4(D+H)(H+z)}
  <\frac{3}{4(1+.866)(.866+.73)}
  <2-\sqrt3,
$$
incompatible with (3). This reduces the suppressed
fallback allowance to $u$.

Ties from $E$ to suppressed actives cost at most $2u$
as in 2374 §3. Indeed a tie to an intermediate mate
forces support at one fan extreme by clipping the $D$-arc
with a $d$-disk. It can reach only the first intermediate
mate from that extreme, by clipping again using that mate
and the other extreme (both low by suppression and no
selected seams). Unit monotonicity gives at most one
such site per extreme.

For retained active targets, use $H$. A single can tie
only neighbors of its center, once each per list.
A selected junction can tie only outside neighbors; charge the
incident end, which must have no singles by the unit
order. Except for fork pivots this and the fallback
give at most $1+s_W$ charges per retained center $W$
with $s_W$ singles. If $s_W\ge2$ the cost is at most
two, giving all $L$ savings at leaves.

Every terminal pivot $B$ including a fork pivot costs
at most $s_B$. To see this, write $P,S$ for its two
neighbors in $H$ and take $BS$ ordinary with $A$ the
leaf at the opposite end of the terminal diameter $BA$.
For a fork $P$ is the **other ordinary neighbor**;
for a nonstar it is the seam neighbor. In either case
$AP,AS,PS\le1$: for a fork the neighbors belong to
different components other than that of $B$, since
$k\ge3$. The angle proof of 2374 §3 applies with
$D<1.155$: in its notation $c=(D+1)(1-D\lambda)>.715$.
For clarity, for either $Z=P,S$ and $v=BZ$ the
difference between the complementary angles made with
$BZ$ by a unit ray tying $Z$ and by $BA$ is
$$
 \arcsin((v^2+\delta)/(2v))-
 \arcsin((v^2+D^2-AZ^2)/(2Dv)).
$$
For either reading the angles from the neighbor ray to the
diameter and to the single are acute by the same cosine laws.
The corresponding sine difference is at most
$\sigma(v-c/v)/(2D)$. A positive difference requires
$v^2>c>\delta$ so the first sine is $\le1/(2d)<.6$
and the angle difference $\le .285\sigma/(1.6D)$.
A negative difference is no larger than the sine
difference. A single tying both neighbors requires
the sum of the two differences zero, splitting the
strict polygon angle at that ray and at $BA$.
Both rays are strictly interior by the unit-list geometry and
strict convexity. Both spans must exceed $.68$ since
$.68-.715/.68+.285/.8<0$. Thus both angles on opposite
sides of the single ray have cosine below $.6$, forcing
$PS^2=(BP-BS)^2+4(BP)(BS)\sin^2(\angle PBS/2)>
4(.68)^2(.8)^2>1$, since the two angles add to a sum below
$\pi$. A junction $J(BS)$ tying $P$
instead would replace the first sine in the $S$ term by
$v/2$, giving a difference at most $-\sigma/2$, again
impossible. For a fork use the same test on the **other**
ordinary side too. A pivot is not a fallback owner.
Here the second sine difference is at most
$-\sigma(D+1-v^2)/(2Dv)$ since $AS\le1$ and $v<1$.
Hence an empty pivot costs zero, one single costs at most
one and two or more cost at most two. This proves (4).

## 3. A tie at a shared pivot still has a unique jump

At a single's supporting arc a tie to another site of $E$
requires a bounding junction farther than $d$ from that
partner. A seam bound requires its pivot to support the
partner. An ordinary bound requires the partner to have a
support on the opposite shore, by the virtual comparison
in §1; a selected bound cannot be farther.

As in 2374 §4 a two-seam reading for a pair of singles
is impossible. Indeed the two centers would have to be
adjacent nonleaves of one path. To check the single numerical change, in
that proof put $x$ for the seam span,
$P=F_D(x)+F_1(x)$, $\eta=p/P$.
The far-seam condition implies a cosine below
$$
 \frac{\delta+\eta^2}{2\eta}
 \le \frac{P}{2\sqrt3}+\frac{p}{2P}
 \le \frac{D+1}{2\sqrt3}+\frac{D-1}{2}<\frac1{\sqrt2},
$$
by increase on $\sqrt3<P\le D+1$. Thus the two single angles
$v,w$ of 2374 §4 are still in $(\pi/4,\pi/3)$; their horizontal
and vertical separations are below $.415,.16$ respectively,
contradicting $d>.89$. This comparison uses only the four
consecutive vertices and the two singles.

Thus every single-single tie crosses the shores of one
jump, unique because different jumps share at most one
vertex. For a single and a junction use the comparison
from the junction toward the single, placing the latter's
support on the opposite shore. For two junctions each
must meet the opposite shore of the other in its support
list. Distinct jumps could not do this: that would require
two shared terminal centers, one on each shore of the first
jump. Thus the junctions are opposite. These arguments
assign **pairs**, not sites; one fork single might occur
in two lists but no tie is counted twice.

If a fork pivot single is facing a partner on the opposite
shore of a given jump, the pivot's **other** ordinary
junction is strictly closer than $d$ to the partner.
Indeed its opposite side uses the other leaf of the fork
and a vertex of the other neighboring component; neither
can support the partner. Apply the virtual comparison.
Thus at a fork pivot, just as at a nonstar terminal pivot,
only the extreme toward the relevant ordinary side can
tie, and only when that junction is absent.

In particular for a partner in the other component, at either
type of support only that ordinary-facing extreme is possible:
at a leaf its seam pivot cannot support the partner, and at
a fork pivot the other ordinary side has just been excluded.
This different-component rule concerns two **singles**; a
junction partner may itself have a support in the same component.

The common-support exclusion of 2374 §4 still applies:
for $X$ tied to $U,V$ with common center $W$, all in $E$,
their rays at $W$ are acute to a mate ray, and $UV\le d<1$
forces the inner half-angle $\theta<\pi/6$. With $z=WX$,
$\delta=2z\cos\theta-z^2$. If $z<1$, the intermediate
unit point on the bisector in $K$ forces a support of $X$
to be at diameter from $W$ by strict convexity, giving
$z\ge\sigma$. Thus also including $z=1$,
$\delta>\min(\sigma(\sqrt3-\sigma),\sqrt3-1)>p/\sqrt3$
by $D<1.155$, impossible. Here the two equal-distance bisector directions
are distinguished by the open semicircle centered at the
mate ray; an intermediate unit point belongs to $K$ because
each of its disks clips the unit circle by a short arc.

Consequently the counts of 2374 §5 hold jump by jump:

* With neither ordinary junction selected, at most three.
  Each matched pair has a pivot extreme, giving at most
  one tie to the opposite list by common support. Across
  different components only the ordinary extremes can tie,
  and the two cross-component readings cannot both occur
  by strict diagonal sum on the boundary of $K$.
* With just $J(WN)$, at most two. From the $W,N$ singles
  only leaves can tie, to the opposite matched pivot.
  Thus the singles at $R$ give at most one tie: if $R$ is
  a leaf only the junction can be its partner, and if a
  pivot only its extreme can tie and all candidate partners
  share $W$. Use the same argument at $S$.
* With both junctions selected, at most two. Only the
  two leaf lists can tie opposite junctions, at most once
  each. A junction-junction tie precludes either by common
  support. If both legs are marked the bound is one:
  the derivative test of 2374 §5 excludes any single tying
  the opposite junction. It uses only the two actual
  junctions within $d$, the two swapped $D,1$ pairs, the
  low base lengths, and a single low to the other centers,
  unchanged here.

## 4. Pin targets and the combined account

Write $I$ for the pins and $T$ for the set of $E$ sites
tied to at least one pin. The pin estimate of
[2169](../no-active-third-distance-mark-2169/theorem.md)
gives at most $2i$ active ties by (3) and $k\ge3$.
All ties on the actual set $I\cup T$ are diameter pairs
if any exist, since its distances are at most $d$ by
no cuts. Thus at most $i+|T|$ pairs suffice for all
pin-isolate ties **and all ties within $T$**, by the
planar diameter bound in 1899. Here a pin-isolate tie means a
tie from a pin to any inactive, including another pin.

Every $X\in T$ inserts beyond an ordinary side $WN$
with missing junction and both legs unmarked. This is
the radial comparison in 2374 §6: for a pin $Y$ with
$YX=d$ the $d$-disk at $Y$ strictly exposes $X$. If the
insertion side $ab$ had a seam pivot or a selected or
marked-leg ordinary junction $O$, then $Oa=Ob=L\ge1$,
$OX\le1$, and segment $OX$ crosses $ab$ strictly by
exposure of both ends. With $O$ as origin this writes
$X=\alpha a+\beta b$ with positive coefficients of sum
greater than one. Now $2Y\cdot a,2Y\cdot b\ge
|Y|^2+L^2-d^2>0$ would give $YX^2<OX^2-L^2+d^2\le d^2$.
Also every support of $X$ must be on the opposite side
$RS$, by crossing each disjoint diameter.

For a single $X$ we must check that even at a shared fork
pivot the extreme is toward **this** jump's junction
$J(RS)$. On the unit arc at its center, at least one
direction from $X$ leads to a bounding junction with
the whole subarc except $X$ outside the $d$-disk of $Y$:
the disk clips the circle by a short arc ending at $X$,
or just touches at $X$. The supporting arc itself has
length less than a semicircle. These points and $X$ are
outside the hull of $H$ and in $K$. By continuity they
all insert beyond the same side $WN$: the exterior
portions beyond distinct sides are disjoint and open
in the exterior of the hull within $K$, by strict
exposure of every active. The far junction must then
be $J(RS)$ by the same two crossings, so it is absent
and there is no intervening actual single. If $X$ is
a junction it is itself $J(RS)$.

Partition $T$ by insertion jump into sets $T_g$. Let
$q_g$ count missing positions at jump $g$ among the two
marks and two junctions. Write $c_g$ for the number
of $E$ ties assigned there except pairs with both ends
in $T_g$. We prove
$$
                      c_g+|T_g|\le1+q_g+L_g.                  \tag{5}
$$
When $T_g$ is empty this follows from §3. If exactly
one side is open (junction absent and neither leg marked) then $q_g=3$, the only
target is the opposite selected junction and $c_g\le2$.

If both sides are open then $q_g=4$ and $|T_g|\le4$,
one ordinary-facing extreme per center. Always $c_g\le3$,
so only $|T_g|=3,L_g=0$ or $|T_g|=4,L_g\le1$ need
attention. There are at most $4+L_g$ candidate sites
including $T_g$: at a pivot only the ordinary-facing
extreme, at each leaf up to two extremes (by clipping,
since all singles are within $d$ of any $E$ partner).
Thus at most one of the candidates is outside $T_g$
in these cases. It has at most two ties across the
jump, one per opposite center by common support. When
$|T_g|=4,L_g=0$ there is no outside candidate. This
proves (5).

Summing (5), using $\sum q_g=f+b_{\rm leg}$, and charging
all $T$–$T$ pairs to the pin account yields
$$
 \begin{aligned}
 \mu(d)&\le h+s+b-(2k-a)-L+3u
           +3i+|T|+\sum_g c_g\\
        &\le h+s+b-(2k-a)+3u+3i+k+f+b_{\rm leg}\\
        &=n-2r-(k-a)-b_{\rm sw}
 \end{aligned}
$$
by (2). Any $T$–$T$ pair not subtracted in its assigned
jump can only weaken this upper bound. The diameter is
rare by the forest hypothesis and when $r\le0$ the
unit distance already suffices. $\square$

## Dependencies and reproduction

Use the local arguments of 2374 as linked above, specifically its
§§1–2 for visibility, the flank and virtual comparisons, §3
for shared slots, §§4–5 for the two-seam and full-jump tests and
§6 for the radial pin comparison. These use its theorem text
with SHA-256 `90e15b27a422844c4606288b060a2c61349221c35be931d5901890b406559eb1`.
Earlier linked local references are pinned at
[2ec06859](https://github.com/blakestone-x/math/tree/2ec06859cb312464d747887120b3f080126dc7d1/Erdos-132-convex-lattice).

The proof is analytic. Run **python3 -IB verify.py** with
assertions and compare [replay.txt](replay.txt). The diagnostic
checks 2,664 sampled diameter words (3,912 suppressed vertices),
304 two-fallback incidence readings, 8,008 local shore and pin
masks and 1,981,969 population profiles. The profiles use only
total leg-or-junction deficit, since (2) and the final sum use
their combined deficit; they need not be realizable. These
checks do not impose an order cutoff or certify geometrical
realizability. The claim excludes single-edge components,
cuts and selected seams and is not a solution of the
unrestricted planar problem.
