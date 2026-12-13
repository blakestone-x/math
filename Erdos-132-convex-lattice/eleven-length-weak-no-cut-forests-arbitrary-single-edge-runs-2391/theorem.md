# Eleven distances on weak no-cut forests: arbitrary runs of single edges

Consider $n\ge23$ distinct sites in the Euclidean plane realizing
**exactly eleven** different positive distances. Normalize the
largest and second largest to $D>1$ and one. Suppose the diameter
graph is a forest with $h\ge4$ nontrivial components, and that the
minimum distance satisfies
$$
                  m\ge w=\sqrt{D^2-1/4}-\sqrt3/2.
$$
A site not incident to a diameter is an isolate. Assume **no cuts**:
no two isolates are at unit distance.

**Theorem.** There are two different distances each occurring on
at most $n$ unordered pairs.

There is no bound on how many single edges can occur consecutively
in the rolling order. This does not cover three components, arbitrary
palettes, cuts, or $m<w$. The proof uses a fourth component explicitly.
It does not apply a smaller-palette population exclusion.

## 1. Scores, and the rule on a whole run

Suppose the conclusion fails. The diameter is rare by acyclicity;
all ten smaller distances are therefore rich (more than $n$ pairs).
By [2086](../diameter-star-forests-all-deficits-2086/theorem.md)
some component is not a star. With $p=D^2-1$, write
$$
  1/512\le m=\lambda_1<\cdots<\lambda_9=d<\lambda_{10}=1<D,
 \quad d^2>1-p,\quad
 \lambda_{j+1}\le2\lambda_j\ (1\le j\le9),\qquad
 \lambda_2^2\le(2+\sqrt3)m^2.
$$
These follow from [2199](../only-low-deficit-diameter-forests-2199/theorem.md)
and [1319](../rich-planar-distance-sharp-gap-1319/theorem.md).
In particular the first label is the **actual rich minimum**, not
a padding label. Call the nine lengths below one low.

We recall the original incidence count, as in §1 of
[2322](../n19-weak-no-cut-diameter-forests-three-or-more-components-2322/theorem.md),
using the rolling mark rule of
[1867](../second-distance-occupancy-defect-1867/theorem.md)
and [1964](../diameter-matching-support-budget-1964/theorem.md).
The $a$ diameter endpoints (actives) are strictly convex. Through
one half-turn the ordered diameters run as pairs of active vertices
in increasing angular order, with the two rows exchanged at the seam.
Each nontrivial component is a block. A step inside a block advances
one end. A jump between blocks, say $(W,R)\to(N,S)$, advances both;
its only possible unit marks are $WS,NR$, and $WN,RS$ are low,
since two blocks meet at most once. All our diagrams use original
terminal edges, even with inserted leaves. At a single advance with
moving-end chord $z$, the turn times $D$ is at least $z$. At a
jump with ordinary sides $x=WN,y=RS$ the turn times $D$ is at least
$$
  |(R-W)-(S-N)|=\sqrt{x^2+y^2+2D^2-WS^2-NR^2}
                    \ge\sqrt{x^2+y^2+2p}.
$$
By Ptolemy $xy\ge p$. Hence each jump costs at least $2\sqrt p$
in this account; more precisely its angle is at least
$2\arcsin(\sqrt p/D)=2\arccos(1/D)$. Four such jumps imply
$p\le\tan^2(\pi/8)<.172$. At least two single advances occur
because of the nonstar.

At most $\max(0,e'-2)$ internal active unit marks occur in a
block of $e'$ edges: only changes of advancing row allow them.
For $\beta$ multi-edge blocks and $b_J$ missing unit marks at
jump $J$, summation including the jumps bounds the total
active units by $a-\beta-\sum b_J$.

An isolate has at most two unit supports. Indeed the active unit
disks have common interior ($D/\sqrt2<1$, using a bounding box),
and [2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
gives the consecutive supports in retained active order after
suppressing only strictly intermediate mates. Each double support
selects one such side, at most once per side. Besides ordinary
sides, these are chords between two mates of a common pivot.
Every such chord $z$ is low: its ends lie on the same side of a
diameter of another component by crossing of the two spokes, and
$z\ge1$ would force the sum of two cross-component diagonals
above two. The two possible unit intersections either miss the
pivot disk or have pivot distance
$\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}< w$ by strict increase in
$z<1$. So only ordinary sides are selected.

There are at most $n-a+\sum j_J$ units involving isolates, where
$j_J$ is the number of selected sides at $J$. Thus
$$
               \sum_J S_J\ge\beta+1,\qquad S_J=j_J-b_J.          \tag{1}
$$
Write $F_j,A_j,B_j$ for jumps with $j$ selections and respectively
zero, one or two missing marks. The only positive scores are
$F_2$ (two), $F_1,A_2$ (one).

We prove the following local rules below:

* An $F_2$ cannot meet a multi-edge block. On either side where
  there is a single edge the next jump must be $B_0$.
* On the single-edge side of $A_2$ the next jump must be $B_0$.
* On the single-edge side of $F_1$ the next jump has negative
  score. Indeed $F_j$ is excluded, as are $A_1,B_2$; $A_2$ is
  already excluded by the preceding rule in reverse.

Cut the cyclic list of jumps into $\beta$ segments from each
multi-edge block to the next, using the whole circuit when
$\beta=1$. Each segment contains one more jump than the number
of intervening single-edge blocks, including a one-jump segment
if none intervene. Within a segment assign each positive jump
except the last position to its immediate successor: this
successor has a negative score at most the negative of the
assigned score. The assignment is injective and none of the
receivers is positive. The last position cannot itself have
score two by the first rule. So the segment contributes at most
one, even when its two boundary blocks coincide. Summing
contradicts (1).

## 2. Placement conventions

Every local rule uses at most three consecutive blocks. Distinct
blocks on either side of a central single edge are nonadjacent,
since $h\ge4$. Their active cross contacts are all low. In
particular every isolate selected in a diagram is low to every
other site except its two specified unit supports, by the support
rule and no cuts. All marked ends or selected isolates taken at
an adjacent jump are genuine distinct sites, not virtual points.

Write $L(t)=\sqrt{1-t^2/4}$ and $J$ for positive quarter-turn.
Reflect so that active order in the diagram is counterclockwise.
On an oriented ordinary side $AB$ a selected isolate is
$$
                       (A+B)/2+L(AB)J(B-A)/AB .
$$
An active diameter mate of an endpoint lies strictly to the left
and at distance at least $D-AB/2>AB/2$ from the midpoint, so the
right intersection misses its unit disk. Pair names in scalars
mean lengths.

Except in cases 2,3 we use a full jump $(W,R)\to(N,S)$ with
$WR=NS=D,\ WS=NR=1$ and $X$ selected on $WN$. There is no loss
in this row choice for a singly selected jump. Swapped distances
to $W,N$ give opposite abscissas and equal heights of $R,S$,
which are on the same side. Thus
$$
 \begin{gathered}
 x=WN,\quad y=RS,\quad p=xy,\quad H=L(x-y),\quad f=L(x),\\
 W=(-x/2,0),\quad N=(x/2,0),\quad R=(y/2,H),\quad
 S=(-y/2,H),\quad X=(0,f).
 \end{gathered}
$$
The turn times $D$ is at least $x+y$. For scalar pruning use
$G=(9818/3125)D>\pi D$.

## 3. The two high-pressure jumps

**Cases 0,1: $F_2$.** Here $Y=(0,H-L(y))$ is selected on $RS$.
Use $x,y,z$ as parameters. In case 0 a multi-edge block is
oriented to finish with $(Z,R),(W,R)$. Set $z=WZ$, a low
common-mate chord. From $RZ=D$ and positive order $W,R,Z$,
$$
             Z=W+\frac{z^2}{2D^2}(R-W)+\frac zD L(z/D)J(R-W).
$$
$ZN,ZS$ are low by the unique meeting of the two blocks. Require
$x+y+6\sqrt p+z+m\le G$: three other jumps, this single
advance and at least one other single advance exist.

In case 1 take the block $NS$ to be a single edge. If the
next jump is not $B_0$, it gives a marked active or selected
isolate $Z$ at unit distance from one of $N,S$, say $N$ by row
exchange. It is low to $S,W,R,X,Y$ by the ordinary side and
nonadjacency rules or exact supports. With $z=XZ$,
$$
                Z=N+(1-z^2/2)(X-N)+zL(z)J(X-N).
$$
Indeed $NX$ is clockwise from $NW$ by $\arccos(x/2)$ and
$WZ<1$ puts $NZ$ strictly inside the corresponding sector
about $NW$. The turn from $NX$ is positive and below $\pi$.
Here require $x+y+6\sqrt p+2m\le G$. Beyond the six base sites
use the five new low contacts of $Z$ in either case.

**Cases 2,3: $A_2$.** Orient the jump $(B,F)\to(P,Q)$ toward
the single edge $PQ$, with $B,P,F,Q$ counterclockwise,
$BQ=1$, $PF<1$, $X,Y$ selected on $BP,FQ$. Set
$x=BP,\ y=FQ,\ z=p/(xy)$, so $0<z<1$ by Ptolemy.
Use the continuous formulas of
[2359 §1](../ten-label-double-selection-order-and-shared-palette-2359/theorem.md):
$$
\begin{gathered}
 i=(x-zy)/2,\quad j=(y-zx)/2,\quad g=\sqrt{1-i^2},\
 k=\sqrt{1-j^2},\quad r=(x/2+i)/(L(x)+g),\
 s=(y/2+j)/(L(y)+k),\\
 Q=(0,0),\quad B=(1,0),\quad P=(1-xi,xg),\quad F=(yj,yk),\\
 q_X=(zy)^2(1+r^2)/4,\quad q_Y=(zx)^2(1+s^2)/4,\\
 X=(q_X/2,\,zy(L(x)+xr/2)/2),\quad
 Y=(1-q_Y/2,\,zx(L(y)+ys/2)/2).
\end{gathered}
$$
The code uses W,N,R,S0 for $P,B,Q,F$. Here $q_X=QX^2,\ q_Y=BY^2$;
$PF^2=1-2xy(gk-ij-z)$ and $XY^2=1+q_Xq_Y/2-2X_2Y_2$.

A jump other than $B_0$ on the far side supplies a marked active
or selected isolate $Z$ with just one unit contact to the base,
$CZ=1$ where $C=Q$ or $P$. Let $A=Y$ or $X$ respectively.
With $t=AZ$ we have
$$
                  Z=C+(1-t^2/2)(A-C)+tL(t)J(A-C)
$$
by the same sector argument as case 1 on $FQ$ or $BP$.
Use $x,y,z,t$ and require
$\sqrt{x^2+y^2+2p}+6\sqrt p+2m\le G$.

Use the continuous
[2359 order lemma](../ten-label-double-selection-order-and-shared-palette-2359/gradient.md)
to require two different squared low labels in the interval hull
of each pair of slots $(QX,FX)$ and $(PY,BY)$. When $x,y$ are
strictly separated in either order require this also for $(x,y)$,
$(QX,BY)$ and $(FX,PY)$. No additional demand is imposed for
the latter three pairs on touching $x,y$ boxes. These signs
do not depend on the number of labels.

## 4. Singly selected full jump and its other neighbor

Orient $WR$ as the single edge, with entries
$(Z,T),(W,R),(N,S)$. Thus $ZT=D$ and the cyclic order is
$W,N,T,R,S,Z$. The jump $WR$ to $NS$ is $F_1$ with $X$ on $WN$.
The only preceding nonnegative scores left to test are $F_j,A_1,B_2$.
Here every cross pair from $Z,T$ to $N,S$ is low.

**Case 4: preceding $F_j$.** Ignore any selections at the
preceding jump. With $z=WZ$ and $v=RT=p/z$, use $x,y,z$.
As in the full trapezoid above,
$$
 e=\frac{z+v}{2D^2}(R-W)+\frac{L(z-v)}{D^2}J(R-W),
 \qquad Z=W+ze,\qquad T=R-ve.
$$
This is the unit vector toward $Z$ from $W$, since $RZ=1$
and $W,R,Z$ are positively oriented. Require
$x+y+z+v+4\sqrt p+2m\le G$. There are seven anchors
$W,R,N,S,X,Z,T$.

**Cases 5,6: preceding $A_1$, same new active on both contacts.**
If $RZ=1$ and $ZW$ is selected, use case 4's formula for $Z$
only. Here $z=WZ$ and $v=p/z$ is merely a lower bound for the
actual $RT$ by Ptolemy. Use $Y=W+ze/2-L(z)Je$.
If $WT=1$ and $TR$ is selected, instead use the formula for
$T$ only, with $v=RT$ the free parameter, $z=p/v$ a lower
bound for $WZ$, and $Y=R-ve/2+L(v)Je$. Both follow from
the stated triangle and orientation without treating a virtual
end as an actual site. In each case $x+y+z+v+4\sqrt p+2m\le G$
still holds, since the preceding turn times $D$ is at least
$\sqrt{z^2+v^2+2p}=z+v$ by the two chord lower bounds.
There are seven anchors, including $Y$ in place of the unused
active; $X,Y$ see every remaining site low.

**Cases 7,8: preceding $A_1$, different new actives.** Write
$(A,C)=(W,R)$ or $(R,W)$, exchanging the names $Z,T$ in
the latter case so that $CZ=1$, $AT<1$ and $TC$ is selected
by $Y$. In both cases $A,C,Z$ and $C,Z,T$ are positive
triples, and $TC$ is the oriented side. Use $x,y,z=AZ,v=CT$.
Both $z,v$ are at least $p$ by Ptolemy. The previous formula
for the marked end and the triangle $CZT$ give
$$
 \begin{aligned}
 e&=\frac{z+p/z}{2D^2}(C-A)+\frac{L(z-p/z)}{D^2}J(C-A),
                &Z&=A+ze,\\
 l&=\frac{v-p/v}2(Z-C)+L(v-p/v)J(Z-C),
                &T&=C+vl,\\
 Y&=C+vl/2-L(v)Jl .
 \end{aligned}
$$
Indeed $l$ is unit with dot product $(v-p/v)/2$ against
the unit ray $CZ$, giving $ZT=D$. Require
$x+y+\sqrt{z^2+v^2+2p}+4\sqrt p+2m\le G$. Use all eight sites.

**Case 9: preceding $B_2$.** Now $RZ,WT$ are low. Name the
selections at $ZW,TR$ as $Y,U$. Use seven primary anchors
$W,R,N,S,X,Y,U$; the verifier denotes $U$ by T in this case.
Take $x,y,c=XY,v=NU$ as parameters (code z denotes $c$ here).
Then
$$
 \begin{aligned}
 Y&=W+(1-c^2/2)(X-W)-cL(c)J(X-W),\\
 U&=R+(1-v^2/2)(N-R)-vL(v)J(N-R).
 \end{aligned}
$$
Indeed $WY$ lies clockwise from $WX$ by $NY<1$, as in the
reversed sector test. At $R$ the ray $RT$ is counterclockwise
from $RN$ by an angle in $(0,\pi)$, strictly less than
$\arccos(RT/2)$ since $TN<1$, $RN=1$. The ray $RU$ is clockwise
from $RT$ by this latter angle, hence clockwise also from $RN$.
These arguments choose the signs without any assumed ordering
between $c$ and $v$.

Here are the expanded expressions used for narrower enclosures.
Put $b=(x-y)/2$, $l=f-H=(y^2-2xy)/(4(f+H))$,
$r=XR=XS=\sqrt{y^2/4+l^2}$. Then
$$
 \begin{aligned}
 SY&=rL(c)+cL(r)>c,\\
 NY^2&=1+x^2c^2/2-2xcL(x)L(c),\\
 XU^2&=1+r^2v^2/2-2rvL(r)L(v),\\
 Y-R&=(-y/2-xc^2/4+fcL(c),\ l-fc^2/2-xcL(c)/2),\\
 U-W&=(x-bv^2/2-HvL(v),\ Hv^2/2-bvL(v)),\\
 SU^2&=1+y^2-2y\{b(v^2/2-1)+HvL(v)\}.
 \end{aligned}
$$
For the first line $WS$ is counterclockwise from $WX$ since
$\arccos b>\arccos(x/2)$, and both chords $SX,XY$ on that
unit circle are below one. Add their central angles; the sum
is below $\pi$. For $XU$ the ray $RX$ is clockwise from $RN$
(determinant $bl-Hy/2<0$ since $|b|\le1/2$, $|l|<y/2$ and
$H>\sqrt3/2$); its cosine against $RN$ is $r/2$ by $NX=1$.
The rest follows by substitution. Require two labels in
$[c^2,SY^2]$ with endpoints rounded outward, and
$x+y+6\sqrt p+2m\le G$.

The two missing active centers are required independently.
For $(B,V)=(W,Y)$ or $(R,U)$, let $M$ be respectively $Z$ or
$T$, $a=BM$. Because $MB$ is the oriented side and $V$ is
its selected point,
$$
                M=B+(a^2/2)(V-B)+aL(a)J(V-B).
$$
Indeed $BV$ is clockwise from $BM$ by $\arccos(a/2)$.
Here $a\ge p$ by Ptolemy, and $a+6\sqrt p+2m\le G$ by the
preceding jump and three other jumps. All six distances from
$M$ to the primary anchors other than $V$ are low, including
the distance to the other selection. Starting at primary depth
seven, bisect $a\in[1/512,1]$ with both endpoints retained,
down to the primary depth plus two. At every level try these
necessary bounds and the palette test with all six extra low
slots and $a$ (possibly redundant). If no subinterval survives
for either required witness, reject. We do not require simultaneous
choices to be mutually compatible, so this only relaxes actual
feasibility. Neither missing center counts toward the fourteen
other auxiliary sites in this case.

## 5. Interval and population checks

In each diagram use every low pair of primary anchors and a slot
$[1-p,1]$ for $d^2$. Slots are for **squared** lengths. The
only high pairs among the anchors are the stated diameter,
crossed unit and support pairs (in case 9 the mates of $Y,U$
off the seven-anchor list are not measured here).
Use closed coordinates $[1/512,1]$ for free lengths and $[0,1]$
for $z=p/(xy)$ in cases 2,3. Enforce $p\le.172$ and the stated
angular bounds with outward lower estimates for $m$.

**Rank constraints.** Use the multi-hit technique of
[2359 §§2–3](../ten-label-double-selection-order-and-shared-palette-2359/theorem.md)
with nine squared low ranks $s_i=\lambda_i^2$. Clip intervals
to $[1/262144,1]$ and process by increasing upper endpoint.
A demand of one or two on $[a,b]$ is met if the latest one
or two stabs are $\ge a$, since all earlier ones are at most
$b$. Otherwise append $b$ for a first stab, or
$\min(b,F_j c)$ for the $j$-th stab after $c$, where
$F_2=3.7321>2+\sqrt3$ in this paragraph and $F_j=4$ for $j>2$.
Allow repeated values at different indices; continue until met.
Reject on empty clipping, more than nine stabs or
$4^{9-j}c<1-p$ after the last stab. The $j$-th stab bounds
$s_j$ from above by induction. When the next is needed,
fewer than the required one or two actual ranks among the first
$j$ can reach $a$, so $s_{j+1}\le b$, and the ratio bound
applies separately. This includes intermediate stabs used to
bridge gaps. Different demands may share ranks.

Take $\eta$ the maximum of $1/262144$ and the computed lower
bound on $w^2$, rejecting any primary slot wholly below it.
Starting at depth seven, choose $k$ disjoint primary intervals by
earliest upper endpoint and strict separation. They require $k$
different labels, even using just one label per double demand.
For the $i$-th such interval, indexed from zero, divide its lower
endpoint by $4^{9-k+i}$, rounding down, to get another lower
bound for $m^2$ by counting at most $9-k+i$ predecessor
ranks. Increase $\eta$ accordingly.

Compute upper bounds on all nine ranks by the forward rule with
clipping now at $\eta$, extending unused positions by a factor
at most four and cap one. Compute lower bounds by the reverse
rule: visit by decreasing lower endpoint, append the lower
endpoint for a first stab from above and thereafter the larger
of that endpoint and the previous stab divided by the applicable
ratio bound; use $3.7321$ for the transition to $s_1$, four
otherwise (also four for unconstrained padding positions below,
with floor $\eta$). Extend until the required one or two recent
stabs are at most the upper endpoint. The same induction in
reverse bounds $s_9,s_8,\ldots$ from below. In particular the
ratio divisions in this step round **down**. Reject disjoint
bounds. Any slot meeting a unique rank range tightens that range
by intersection; reject if none can meet it. Increase $\eta$
using the lower bound on $s_1$. These are necessary bounds on the
actual ordered ranks, not an assertion that every ordering in
the intervals is realizable.

**Auxiliary sites.** Use at least $q=16$ sites outside the seven
anchors in cases 0–6, $q=15$ outside the eight in cases 7,8, and
$q=14$ outside the seven plus the two missing active centers in
case 9. The required low contacts to primary anchors are exactly
the following for purposes of the test (other low contacts may
also occur):
$$
 \begin{array}{c|c}
  \text{case}&\text{measured isolates each auxiliary sees low}\\\hline
 0,1,2,3,5,6,7,8 & X,Y\\
 4 & X\\
 9 & X,Y,U
 \end{array}
$$
Indeed every support is accounted for. Auxiliary distances to
other anchors may in general be any of the eleven ranks.
In cases 2–9 the two central single-edge ends have no further
diameter mates, so distances to them are at most one. All
auxiliaries must obey the same lower separation bound.

For $k=9$, use the nine bounded low ranks (further intersecting
any unique compatible range as above) and $1,D^2$. For the unit
base $W,S$ or $Q,B$ in cases 2,3, try all ordered pairs $a,b$
of these squared ranks. In that frame a candidate has coordinates
$(l,\pm\sqrt{a-l^2})$ with $l=(1+a-b)/2$. Ignore only a strictly
negative squared ordinate and try both signs even at tangency.
Check the low contacts in the table and compatibility with any
rank at the two other jump vertices and the extra seventh anchor.
If fewer than $q$ candidates survive, reject: at a fixed actual
palette a ranked pair and sign give at most one site.

Here is a separate **fourth-diameter test** for $k=9$ in cases
2–9. The central single edge and its two neighbors occupy three
blocks. A fourth block supplies a diameter with both ends among
the auxiliaries: choose any edge of that block. Both ends are
low to the central pair since that block is nonadjacent to it.
They are low also to all measured isolates and at most unit to
every other measured anchor. Enumerate such candidates by the
same two-circle calculation, with the first base contact low
and the second at most unit (the base begins on the central
edge). Retain candidates meeting those conditions at every
anchor, and require two different candidate indices compatible
with squared separation $D^2$. No assertion about which of the
other auxiliaries are active is needed.

**Spatial and shared-label checks.** From depth seven also
cover the auxiliary positions by bisecting both coordinates
of the closed square $[-2,2]^2$. It suffices by $D<1.12$ and
the position of $W$ or $Q$. A square must allow every primary
anchor distance squared to meet $[\eta,D^2]$; in cases 2–9 it
must also allow distances at most one to the central pair.
Require the low contacts in the table, and also require a low
contact wherever both upper ranks are excluded. Each such slot
must meet a low rank bound. For $k<9$ additionally redo forward
stabbing with the extra low slots.

Merge a surviving square with a prior rectangle only when the
bounding rectangle has diagonal strictly below $\sqrt\eta$;
start a new rectangle when not merged and the side is strictly
below $\sqrt\eta/16$. Subdivide if neither applies. Each
rectangle then has capacity one. A completed cover with fewer
than $q$ rectangles rejects; reaching $q$ or exceeding 5,000
visits defers, never rejects.

From depth ten with $5\le k<9$, repeat the cover recording
the squares and their rectangle IDs. Defer on reaching 64
rectangles, needing more than 1,000 recorded squares or
exceeding 20,000 visits. On completion try every sorted tuple
with repetition of $9-k$ bins from the sixteen closed intervals
$[i/16,(i+1)/16]$, $0\le i<16$. Keep a square only if every
extra low slot missing all $k$ disjoint intervals meets some bin
in the tuple. Count distinct IDs with a kept square. Reject only
if every tuple leaves fewer than $q$ IDs. Indeed, after choosing
a squared label in each of the $k$ intervals, place all other
actual squared low labels in bins (either choice at a common
endpoint). This yields one tuple that works simultaneously for
all actual auxiliaries, which require different IDs since their
separation is at least $\sqrt\eta$.

## 6. Replay

The [verifier](verify.cpp) uses the outward fixed-point and
shared-bin methods of the public ten-label certificates, with
the new roles, reverse rank test, fourth diameter and independent
polar witnesses above. Integer endpoints have units $2^{-34}$.
All interval products use four extrema, signed 128-bit
intermediates and outward shifts. Positive reciprocals use
integer quotient and one-unit upper enlargement. Roots correct
a floating guess by exact integer squares in both directions
and use one-unit upper enlargement. Square and root bounds clip
at zero. Checked interval sums and products after rescaling
have magnitude below $2^{61}$; squared-rank ratio updates
involve integers at most $2^{34}$ before multiplication by
the indicated small constants.

The primary grid bisects every parameter at each step, covering
both closed halves. Depth caps are 17 for cases 0,1,7,8 and
16 otherwise. Unresolved terminal boxes count as open and
cause assertion failure. The three numbers grouped after the
population count are diagnostic subcounts; a rank-bound
rejection there need not increment any of the three.

```sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify > actual.txt && diff -u replay.txt actual.txt
```

Alternatively run each of the ten cases by passing its number
$0,\ldots,9$ to the executable and concatenate outputs in that
order. The [reference replay](replay.txt) gives zero open boxes
in all ten cases. Thus the three local score rules hold, proving
the theorem.
