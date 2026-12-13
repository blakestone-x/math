# Eleven distances and two diameter components, with no cuts

**Theorem.** Let $n\ge23$ distinct planar points have at most eleven
distinct distances. Scale the largest two distinct distances to
$D>1$ and one. Suppose the diameter graph has exactly two nontrivial
components and no pair of diameter isolates has distance one.
Assume the minimum separation satisfies
$$
 m\ge w=\sqrt{D^2-1/4}-\sqrt3/2.
$$
Then two distinct distances each occur on at most $n$ unordered
pairs. For $n=23,24$ the eleven-distance hypothesis can be omitted.

This extends the label allowance of
[2372](../ten-label-two-diameter-components-weak-no-cuts-2372/theorem.md)
(commit 362563c885559cac180170b30bbea6538a321a00), not by assuming
the old charts work unchanged, but by measuring two different
eight-site configurations and using the spectrum forced by actual
double-flank contacts on the residual path. Neither hull size nor the
number of isolates is fixed.

## 1. Active count and the two jumps

Call a distance rare if it occurs at most $n$ times, rich otherwise.
Suppose the conclusion fails. By
[2199](../only-low-deficit-diameter-forests-2199/theorem.md) we have a
forest and third-largest distance $d$ with $d^2>1-p$, $p=D^2-1$.
The diameter is rare, so every smaller length is rich. By
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md) the next
length above a rich length is less than twice it. Thus the low
lengths (those below one) fit a list
$$
 0<\lambda_1<\cdots<\lambda_9=d<\lambda_{10}=1,\qquad
            \lambda_{i+1}\le2\lambda_i,
$$
padding below $m$ by successive halvings if necessary.
At orders 23 and 24 the label bound follows anyway: there are at
least two diameter pairs, and $2+11(n+1)>\binom n2$.

We use only the topology, scale and counting argument *through*
(2) of [2342](../ten-label-two-component-diameter-forest-reduction-2342/theorem.md)
(commit 395abad3825d0997b9e22b1c068e91341312d59a), not its
eight-low-label chart or its theorem. For clarity we give the
precise interface. Write $t\ge s$ for the tree graph diameters
in edges. Two stars are covered by
[2215](../two-diameter-stars-all-jumps-2215/theorem.md).
If $t=3$ and $s\le2$, use
[2244(3)](../at-most-five-diameter-endpoints-rarity-2244/theorem.md)
for a bare four-vertex path plus any star, and
[2228](../two-components-double-star-star-no-cuts-2228/theorem.md)
for the remaining double stars plus a star ($n\ge19$, no cuts,
rich unit and $1-d^2<p$). Thus $t\ge4$ or $t=s=3$.

As in 2342 §1, $D\le2/\sqrt3$. For $t\ge4$ the terminal edges of
a longest path and one diameter of the other component induce a
matching; their three gaps in direction modulo $\pi$ are each
at least $2\arccos(1/D)$ by exchanging heads. For $t=s=3$, take
all four terminal edges. At least two such gaps are across
components, the others at least $2\arccos((1+1/D)/2)$ since
at most one exchanged length can be a diameter. The gap sum is
$\pi$, giving the bound in both cases. In particular $d^2>2/3$
and $D^2<1+d^2$.

In the rolling active polygon order recalled in 2342, each tree
supplies a block of diameters, with the two coordinates exchanged
after one traversal of the blocks. A jump $(W,R)\to(N,S)$ between
blocks has two low ordinary sides $WN,RS$ and two possible marks
(active units) $WS,NR$. These ordinary sides cannot be crossed
legs at the other jump since the terminal edges of the long block
are disjoint. A selection is an actual isolate supported at one
by both ends of an ordinary side. Every isolate has at most two
unit supports, and the doubles are precisely selections, at most
one per side: the diameter scale gives interior to the active
unit-disk intersection, and [2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
gives its retained support order. Any other junction is between
mates of a common pivot. Their chord $z$ is low by crossing with
a disjoint-component diameter as in 2342 §2, and the feasible
junction has distance $\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<w$ from
the pivot. This exclusion works also at $m=w$.

Write $u$ for the number of strictly intermediate mates in fans
and $b$ for missing internal marks at switches of single advances.
Suppressing intermediate leaves for description produces the
longest paths; restoring them repeats single advances at the
corresponding pivots. Thus there are $\max(0,k-2)$ switches in
a block of graph diameter $k$, each with one possible mark
between the outside ends of its three actual successive diameters.
Put $\beta=1+[s\ge2]$, $i$ the unsupported isolate count and
$a$ the number of active sites. At jump $j$ let $b_j$ count
missing crossed legs, $q_j$ selections and $S_j=q_j-b_j$.
Active units number $a-u-\beta-b-b_1-b_2$; no cuts means the
other units number $n-a-i+q_1+q_2$. All counts are original.
Hence
$$
                     S_1+S_2\ge\beta+1+u+b+i.                 \tag{1}
$$
None of the inputs to (1) uses the number of low labels.

## 2. Two ways a score of two would have to occur

Call a jump full double if $q_j=2,b_j=0$, the only score-two
case. It has two selected isolates $X,Y$ on $WN,RS$.
The following two configurations are excluded in §3.

**Mode 0.** Orient the jump to have a block of graph diameter
at least three ending there, and suppose its final three actual
entries before the jump are
$$
                      (Z,T),(Z,R),(W,R)
$$
with $WT=1$. The six actives have order $W,N,T,R,S,Z$ up to
reflection. Here $WZ,RT$ are low by the common-mate argument;
$ZN,ZS$ are low as well. Indeed $Z$ is two steps back on the
longest path, off its other terminal edge when the block length
is at least four; at length three the other block also has length
at least three whenever we use such an end, so $N,S$ are off
their other terminal edge. Allow $TN,TS$ separately to be low or unit, including a possible
mark at the far end. In particular they cannot be diameters.
The three entries use the real turn: if the preceding run has
extra leaves, $T$ need not be the retained path vertex.

**Mode 1.** The middle edge $(W,R)$ is a whole single-edge
block. Suppose a full double goes out of it to $(N,S)$ and the
jump into it has positive score. We may exchange rows so that
on that incoming jump, from $(Z,A)$ say, $RZ=1$ and a selection
$T$ on $WZ$ is present. Indeed the incoming jump either has both
marks and a selection or both selections and a mark. The active
order on the measured actives is $W,N,R,S,Z$ up to reversal.
We have $WZ=z<1$, and $z\ge p$ by Ptolemy:
$D^2\le WZ\cdot RA+RZ\cdot WA\le z+1$. The path component
has diameter at least four, so $ZN,ZS$ are at most one even
if some three-step marks are present. The named doubles have
only their specified supports.

These exclusions suffice. If $\beta=2$, (1) requires a full
double. With only one, $u+b=0$ so the incident long end gives
mode 0. With two, $u+b\le1$; at $t\ge4$ the two ends of the
long block use distinct final runs and distinct switches.
A failure of the required end uses either an extra leaf in
that end run or a missed mark at its switch. Thus one of the
two ends still supplies mode 0. At $t=s=3$ an absent switch
could affect both ends of one block, but there is then a
completely intact other block. The same choice of an intact
block handles a restored leaf. If $\beta=1$ and there is a
full double, a positive opposite jump gives mode 1; otherwise
(1) forces $u+b=0$ and the long end supplies mode 0. Orienting
a traversal backward and exchanging rows is allowed throughout.

Consequently every score is at most one. Equation (1) forces
$\beta=1$, $u=b=i=0$ and both scores one. Thus the original
graph outside isolates is a bare path $P_0,\ldots,P_t$,
$t\ge4$, plus an edge. All three-step chords are unit, with
no other active units except the crossed marks. At each jump
both legs are marked with one selection, or one leg is marked
with two selections. All other isolates are singles at an
active unit support.

## 3. The eight-site certificates

Here are the computations justifying both local exclusions.
Write $x=WN,y=RS,z=WZ$, $F(v)=\sqrt{1-v^2/4}$, and
$f=F(x),g=F(y),h=F(x-y),a_0=(x+y)/2$. Choose the stated
orientation counterclockwise, and write $J$ for positive
quarter-turn. Swapped unit and diameter distances give
$$
 W,N=(\mp x/2,0),\quad R,S=(\pm y/2,h),\quad D^2=1+xy,
 \qquad X=(0,f),\quad Y=(0,h-g).
$$
Indeed subtraction of squares gives opposite projections and
equal positive heights for $R,S$; the other unit intersections
miss opposite active disks since $f,g,h\ge\sqrt3/2$.

In mode 0 set
$$
 e=\frac{z(R-W)}{2D^2}+\frac{F(z/D)}D J(R-W),\quad Z=W+ze,
 \quad q=\frac{z^2-xy}{2z},\quad T=W+qe-\sqrt{1-q^2}\,Je .
$$
These projections follow from $RZ=TZ=D, WT=1$ and the signs
from the orientations of $W,R,Z$ and $W,T,Z$. Clip $q$ to
$[-1,1]$ or reject if disjoint. In mode 1 set
$$
 v=p/z\le1,\quad e=\frac{(z+v)(R-W)/2+F(z-v)J(R-W)}{D^2},
 \quad Z=W+ze,\quad T=W+(z/2)e-F(z)Je .
$$
Here $RZ=1$ gives the projection and $W,R,Z$ the sign.
The angle between $WR,WZ$ is acute. The other unit intersection
at $W,Z$ makes angle greater than $\pi/3$ from $WR$ at $W$,
impossible since $RT<1$. All denominators are positive.

The [chart](chart.cpp) uses squared low distances. Common to both
modes are $x,y,XY,YW,XR,z,XZ,YZ$. In mode 0 add $ZN,ZS,TX,TY,TR$
and a slot $[2-D^2,1]$ for the squared third distance. In mode 1
add $TN,TR,TS,TX,TY$. Finally include $TN,TS$ in mode 0 or
$ZN,ZS$ in mode 1 as low unless their squared intervals include
one, when they impose no restriction (represented by $[0,1]$).
In mode 0 the expanded squared formulas for $ZN,ZS,XZ$ use
$O=Z-W$: they are respectively
$x^2+z^2-2xO_x$, $1+z^2-(x-y)O_x-2hO_y$ and
$1+z^2-xO_x-2fO_y$.

The interval rules adapt [2341](../ten-label-full-diameter-jump-obstruction-2341/theorem.md),
[2352](../ten-label-one-selected-marked-run-2352/theorem.md)
and [2359](../ten-label-double-selection-order-and-shared-palette-2359/theorem.md)
to **nine** low squares and **fifteen** auxiliaries. We give
the full tests because their rejection counts do not transfer
from eight labels.

* Cover $[1/512,1]^3$ by 64 equal bins of $[0,1]$ on $z$
  clipped to the domain; bisect $x,y$ at the first six
  levels and all three thereafter through depth 14, with shared
  endpoints. Reject $3xy>1$, infeasible projections, or a slot
  strictly below $w^2$, using interval bounds. The domain follows
  from nine ratio steps to one.
* Visit slots by increasing right endpoint, clipping to
  $[1/262144,1]$ and rejecting empty intervals. If the last
  stab hits the interval, continue; otherwise use its upper end
  for the first stab or the smaller of that end and four times
  the last stab for each new stab, repeating until the interval
  is reached. Reject if more than nine stabs are needed or even
  advancing by factors four to the ninth stab cannot reach
  $2-D^2$. Inductively stab $j$ dominates $\lambda_j^2$:
  an interval not reached yet has lower end above the last stab,
  so it needs a later rank, which bounds the next true label by
  its upper endpoint. The ratio condition gives the other bound.
  The same holds on a bridge inside this loop. Thus unused labels
  are allowed.
* At depth at least eight take $k$ strictly separated slots by
  earliest right endpoint. They require distinct squared labels.
  For slot $j$ counting from zero the actual label index is at
  most $10-k+j$. Hence the minimum squared separation is at least
  its lower endpoint divided by $4^{9-k+j}$. Combine these
  lower bounds with $1/262144$ and $w^2$ to obtain a lower
  bound $M$. There are at least $n-8\ge15$ additional sites;
  all are low to $X,Y$ by the exact supports and no cuts.
* When $k=9$ the separated intervals enclose all low squares.
  Try each ordered pair of squared labels $l,r$ among these,
  one and $D^2$, for distances to $W,S$. Since $WS=1$, the
  coordinate along $S-W$ is $b=(1+l-r)/2$ and the normal
  coordinate is $\pm\sqrt{l-b^2}$. Keep both signs, rejecting
  strictly negative radicands. Require distances to $X,Y$ to
  meet low intervals and those to $R,N,Z$ to meet some label;
  $T$ is ignored for this test. Each ordered pair and sign
  represents at most one site for any fixed actual geometry
  and palette. Fewer than fifteen candidates exclude the box.
* Otherwise or if still undecided, subdivide the auxiliary
  square $[-2,2]^2$ (sufficient by $D\le2/\sqrt3$ and the
  coordinates of $W,N$). Test all eight squared distances
  against $[M,D^2]$. Add forced lows to the primary stabbing
  test: always to $X,Y$, otherwise unless a high contact is
  possible. Allowing extra high contacts only relaxes the test.
  Each retained cell is assigned to a class with a containing
  rectangle of squared diagonal strictly below $M$; merge by
  testing the enclosing rectangle, or start a new class once
  the squared side is below $M/256$. Each class fits at most
  one actual site. Fewer than fifteen classes suffice.
* A second pass from depth ten with $k\ge5$ may also use the
  other $9-k$ low labels simultaneously. Cover $[0,1]$ by
  sixteen equal closed bins and take all nondecreasing tuples
  of $9-k$ bins, repeats allowed. Every actual palette has such
  a tuple, **the same** for all its sites. A forced-low interval
  missing the $k$ known intervals must meet a bin in the tuple.
  For each tuple count the classes with at least one retained
  cell passing all these tests. Reject only if every tuple
  gives fewer than fifteen. Reaching a resource cap in either
  pass merely defers the primary box.
* Endpoints are scaled integers in units $2^{-34}$, with
  signed 128-bit products, outward shifts, positive reciprocal
  bounds and integer-corrected square roots. A floating estimate
  only seeds the two integer correction loops. Uncertain zeros
  in possible radicands are kept. Checked magnitudes ensure the
  integer operations fit. All primary terminal boxes must close.

The numbers of leaves (basic bounds, stabbing, auxiliary capacity,
open) are $(6009,564772,10472,0)$ and $(9349,648097,18577,0)$.

## 4. Alternating path and incidence bounds

The deductions on the resulting path use the local geometry of
[2346 §§2–5](../n21-long-diameter-tree-and-edge-weak-no-cuts-2346/theorem.md)
(commit dd4fd9a9fa8def89c3efe6708b7281a7346d343f), **not** its
21-point budget, label count or final interval tests.

Orient each path diameter from its even to its odd endpoint.
In order they turn positively up to reflection, in an interval
of width less than $\pi$ by the rolling polygon order. Each turn
is below $\pi/3$ by its low two-step chord. For consecutive turns
$\alpha,\gamma$, writing $u=\tan(\alpha/2),v=\tan(\gamma/2)$,
the three-step unit condition gives
$$
          1-D^{-2}=\frac{8uv(1-uv)}{(1+u^2)(1+v^2)} .
$$
As in 2346 §2 this increases strictly in each variable:
$1-u^2-2uv>0$ in the first derivative, and symmetrically.
Thus the turns alternate; call the first two $\alpha,\gamma$.
A shift by two is a rotation through $\alpha+\gamma$ about
a fixed center, since it carries consecutive vectors to their
images by this linear rotation. If $t\ge21$ then
$10(\alpha+\gamma)<\pi$, so the ten distances from $P_0$
to $P_2,P_4,\ldots,P_{20}$ strictly increase, and all are low.
This is impossible. Hence $t\le20$.
For $t\ge7$, $3(\alpha+\gamma)<\pi$, so each five-step
chord has squared length $1-2p\cos(\alpha+\gamma)<1-p<d^2$
by 2346 §2 (the rotation recurrence on odd chords).

We use the three necessary incidence tests in 2346 §3, with
the population-independent transfer in 2372 §3. Their assumptions
are exactly the stated original decoration, low sides, scale
$D^2\le4/3,\ D^2<1+d^2$, degree at most two, and at least two
isolates for the strict midpoint in the visibility proof. The last
condition holds even if $t=20$ is provisionally allowed: each
jump has at least one selection. We recall the tests to specify the
[ledger](rows.cpp):

1. High means one or $D$. At each pin active targets at $d$ must
   immediately flank its high block in cyclic active order.
2. A selected junction has controllers given by the opposite
   endpoints at a two-leg jump or all four endpoints at a one-leg
   jump. A single uses the controllers of the **unselected** ends
   of its support arc, using the common pivot at a seam. Two
   isolates at $d$ each need a support among the other's controllers.
3. At every active list its unit row: active unit at diameter
   from the predecessor, preceding selected junction, ordered
   singles, following selected junction, active unit at diameter
   from the successor, omitting absent entries. For $XY=d$ and
   every such row containing $X$, erase entries high to $Y$.
   Then $X$ is first or last; it must be first if $Y$ is
   the predecessor, last if successor. Coincidence is not high.
   Impose the tests both ways.

We may delete all but first and last single in a pile (all
singles with the same support), retaining a sole single once.
Indeed a $d$ partner of any deleted middle single could not be
its support and would be within $d$ of both brackets by no cuts
and their unique support. On the unit circle a disk of radius
$d<1$ containing the brackets contains their intervening open
short arc strictly, by the positive dot-product threshold;
the support arc has span less than $\pi$ by any other active disk.
This also rules out two deleted partners. Thus **no** original
$d$ edge is lost or merged. Removing singles preserves the
necessity of the tests on the remaining rows, since no active,
double, or support is removed, and deleting other row entries
cannot undo an extremal position. We always estimate original
multiplicity, never invoke richness after deletion.

Say an index $2\le j\le t-2$ has a **witness** if an actual single
at $P_j$ sees both $P_{j-2},P_{j+2}$ at $d$. We prove that
$t\ge7$, there is a witness of each parity, and at least one
witness has $\max(j,t-j)\ge5$.

The ledger uses the two starts $(0,1),(1,0)$ on the path, advancing
the earlier endpoint at each step, followed by $(t+1,t+2)$
for the separate edge and returning to the exchanged start.
The consecutive lists on the two rows, suppressing repeats, give
the active order. At each jump modes 0 and 1 mark both legs and
select the corresponding row's side. Mode $2+j$, $j=0,1$, selects
both sides and omits the crossed mark leaving row $j$. Count
eligible unordered pairs once with the above tests and the five-step
exclusion at $t\ge7$. Let $C$ be the count and $n_c$ the number of
vertices kept.

* At $4\le t\le8$ take all $2\cdot4^2\cdot3^{t+3}$ lists
  (zero, one or two singles at each active, without a population
  filter). The maxima of $C$ are respectively $19,22,23,25,27$.
  Thus $t\ge7$. At $t=7,8$ only
  $e=C-\max(n_c,23)>0$ could matter, since
  $\mu(d)\ge n+1\ge\max(n_c,23)+1$.
  There are respectively 72 and 652 such lists, with maximum
  $e$ one and two. In each, the verifier asserts at least $e$
  candidate witness singles in **each** of the three classes
  (even, odd, maximum span at least five). The two required
  edges of different singles are disjoint as pairs. At most
  $e-1$ of the eligible pairs can be absent, so each class
  supplies an actual witness, even at equality. The classes
  themselves need not be disjoint.
* At $9\le t\le20$ omit all singles of interior piles,
  those at $3\le j\le t-3$, and compress the other piles as
  above. The ledger uses $2\cdot4^2\cdot3^8=209952$ lists
  for **each** $t$. It checks $C-(n_c-(t-5))\le2$.
  This covers every original $d$ edge not incident to an
  interior single. We kept the interior active sites in the
  tests but reserved their $t-5$ vertex allowances.
  
  Indeed an interior single at $P_j$ has no isolate $d$ target.
  A target would need support at $P_{j-1}$ or $P_{j+1}$ by
  the two seam controllers. Both these vertices are off both
  terminal edges, so the target must itself be a single.
  The two actual units $P_{j-3},P_{j+3}$ bounding the row of
  $P_j$ both survive erasure against this target, a contradiction.
  Only the active flanks $P_{j\pm2}$ remain possible. Each
  can be hit at most once in the pile, by strict angular
  monotonicity from the corresponding polygon side along that
  unit row (2346 §3). Thus a pile of $k$ singles costs at most
  two edges, and at most $1+k$ including $k=0$. It saves at least
  one from $1+k$ unless $k=1$ and that single witnesses both
  flanks. This counts the **original** pile, however long.
  Adding these bounds to $C$ gives $\mu(d)\le n+2$ minus
  at least one per nonsaturating interior pile. At most one
  interior pile fails to saturate. Since there are at least
  four consecutive interior indices, each parity supplies
  a witness; every index at these lengths has maximum span
  at least five.

## 5. The ten forced low distances

Write $x=2D\sin(\alpha/2), y=2D\sin(\gamma/2)$ for the two
alternating two-step lengths. At a witness the two flank
rays are separated by $\pi-(\alpha+\gamma)$ by the rotation
above. The single is on the internal bisector, since its
projection on either ray is positive by $d<1$. Hence
$$
      1-d^2=2x\sin((\alpha+\gamma)/2)-x^2
$$
at one parity and the same with $y$ at the other, as in
2346 §5. The other factored root is impossible:
$$
 x+y=4D\sin((\alpha+\gamma)/4)\cos((\alpha-\gamma)/4)
       > 2\sin((\alpha+\gamma)/2).
$$
Therefore $\alpha=\gamma=\theta$.

Identify the plane with the complex plane. Up to translation
and rotation $P_j=R(-1)^j e^{ij\theta}$, since these consecutive
vectors have the required lengths and directions, where
$$
  2R\cos(\theta/2)=D,\qquad 2R\cos(3\theta/2)=1,\qquad
  D^{-1}=2\cos\theta-1 .
$$
The witness at $P_j$ lies one unit radially inward along the
flank bisector, hence at $-gP_j$ with $g=1/R-1$ in these coordinates.
Put $u=2-2\cos(\theta/2)$, $q=4u-u^2=2-2\cos\theta$,
so $g=(1-q)(2-u)-1$. Define $c_j=2\cos(j\theta)$ by
$c_0=2,c_1=2-q,c_{j+1}=c_1c_j-c_{j-1}$.

With $\psi=\arccos(1/D)$ we have
$(t-1)\theta+4\psi\le\pi$ by the two direction gaps to the
separate edge. Consequently
$$
 0<u<U=.0183,\qquad\text{and if }t\ge9,\quad u<L=.0144 .
$$
For the first test use $3\theta+2\psi\le\pi/2$, for the second
$4\theta+2\psi\le\pi/2$. At the indicated upper test value
the two cosines $c_j/2$ and $2(1-q)^2-1$ ($j=3,4$ respectively)
are positive with sum of squares strictly less than one; both
angles are in the first quadrant there ($\theta<\pi/8$ and
$\psi<\pi/4$ by direct cosine comparison). Thus the sum exceeds
$\pi/2$ there, and the angles increase with $u$.

Consider **squared lengths divided by $R^2$**, not the lengths
themselves. The following ten entries are all realized and low:
$$
 \begin{array}{ll}
 A_j=2-(-1)^j c_j, & j=2,4,5,6,7,\\
 B_j=1+g^2+(-1)^j g c_j, & j=1,2,3,4,5.
 \end{array}
$$
The first row uses path chords, the second uses a witness
with at least five steps in one direction, to path vertices
at those offsets. It is a single, so no such distance is high.

The exact [polynomial tests](spectrum.py) give on $0<u\le U$
$$
 B_1<A_2<B_3<A_4<B_5<\min(A_6,A_7)
 \le\max(A_6,A_7)<A_5<B_4<B_2 .
$$
Thus only $A_6=A_7$ needs consideration. This means
$\cos(6\theta)=-\cos(7\theta)$, equivalently
$\cos(13\theta/2)\cos(\theta/2)=0$, hence $\theta=\pi/13$
since $0<\theta<\pi/8$. The tests give $A_6<A_7$ up to $L$
and $A_6>A_7$ above $H=.0148$ through $U$ (including $H$).
Thus $L<u<H$ and $t=7$ or 8.

Choose an actual witness of each parity. Their indices in
$[2,t-2]$ have odd difference $j=1$ or 3. The two different
singles themselves have a low distance by no cuts. Its squared
value divided by $R^2$ is $C_j=g^2(2+c_j)$. On $[L,H]$ we
have strictly
$$
        A_6<C_3<A_5<B_4<C_1<B_2 .
$$
At the coincidence this gives the tenth low label, seventh
in increasing order of these ten for $j=3$, ninth for $j=1$.
This contradicts the allowance of nine.

For each strict polynomial inequality on $(l,r]$ the script
expands its difference at $u=l+(r-l)v$ in the Bernstein basis
of its degree. Nonnegative coefficients and positive last
coefficient prove strict positivity for $0<v\le1$; the script
also checks a positive initial coefficient if $l>0$. Arithmetic is rational throughout.
This completes the proof.

## Reproduction

Use GCC with assertions enabled and Python 3 with the standard
library. The [reference output](replay.txt) lists chart counts,
then path length, number of masks, maximum eligible count,
number of positive excess lists at lengths seven and eight,
maximum positive excess (or the boundary allowance overrun at
lengths nine and up), then the polynomial guards.

```
g++ -std=c++20 -O3 chart.cpp -o chart
g++ -std=c++20 -O3 rows.cpp -o rows
(./chart && ./rows && python3 -IB spectrum.py) | diff -u replay.txt -
```
