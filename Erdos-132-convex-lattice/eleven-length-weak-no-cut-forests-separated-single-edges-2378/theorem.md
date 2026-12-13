# Eleven distances without cuts: single edges separated in the diameter order

Let $n\ge23$ distinct planar sites realize **exactly eleven**
positive distances. Normalize the largest two to $D>1$ and one.
Suppose the diameter graph is a forest with $h\ge3$ nontrivial
components, no two of which are consecutive single-edge components
in the cyclic rolling diameter order. Call sites not incident to any
diameter isolates. Assume no two isolates are at unit distance
(**no cuts**) and the minimum distance $m$ satisfies
$$
        m\ge\sqrt{D^2-1/4}-\sqrt3/2 .
$$

**Theorem.** Two different distances each occur on at most $n$
unordered pairs.

There is no restriction on the shape or order of the multi-edge
trees. We do not treat adjacent single-edge components, a smaller
minimum, or arbitrary numbers of distances here. The proof uses new
eight-site tests with nine low lengths; it does not apply a
ten-distance exclusion at a larger palette.

## 1. The original incidence count

Suppose otherwise. All-star forests (including single edges) satisfy
the conclusion by [2183](../three-diameter-stars-low-deficit-2183/theorem.md)
at $h=3$ and [2086](../diameter-star-forests-all-deficits-2086/theorem.md)
at $h\ge4$. Hence there is a nonstar. The diameter is rare by
acyclicity, so all other distances are rich. By
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md),
with $p=D^2-1$, we have
$$
 1/512\le m=\lambda_1<\cdots<\lambda_9=d<\lambda_{10}=1<D,
 \qquad \lambda_{j+1}\le2\lambda_j\quad(1\le j\le9).
$$
Call the first nine distances low. By the forest high-deficit
alternative [2199](../only-low-deficit-diameter-forests-2199/theorem.md),
$d^2>1-p$. For scale take two disjoint diameters of a nonstar
and one in each of two other components. As in
[2322 §1](../n19-weak-no-cut-diameter-forests-three-or-more-components-2322/theorem.md),
each projective direction gap is at least
$2\arccos((D+1)/(2D))$ by exchanging heads (both swapped
pairs cannot be diameters in a forest), and at least two gaps
are at least $2\arccos(1/D)$ across components. Their sum is
$\pi$. At $D=1.12$ the cosine of the sum of the two different
half-gap bounds is $(1325-\sqrt{327\cdot159})/1568<.7$, so
$D<1.12$ and $p<.255$.

Here are the precise geometric inputs, independent of the population
and palette size. Use the original rolling list of diameters,
[1867](../second-distance-occupancy-defect-1867/theorem.md)
and [1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md).
The $a$ diameter endpoints (actives) are strictly convex; the order of
the directed diameter pairs is increasing through one half-turn with
a row exchange at the seam. Each component makes a block. Inside a
block only one end advances at each step. At a jump
$(W,R)\to(N,S)$ between blocks both ends advance. Its possible
active unit marks are $WS,NR$, and the ordinary sides $WN,RS$
are low. Indeed the two blocks meet only once since $h\ge3$.
An internal active unit mark can only occur at a change of
advancing row, and each change allows at most one mark. If a block
has $e'$ edges it thus permits at most $\max(0,e'-2)$ internal
marks. In particular if $\beta$ is the number of multi-edge blocks
and $b_J$ counts missing marks at a jump $J$, the total active unit
count is at most
$$
      2h-\sum_J b_J+\sum_{\rm blocks}\max(0,e'-2)
                      =a-\beta-\sum_J b_J.
$$
This is an upper bound on the original tree, even with extra leaves.

An isolate has at most two unit supports. Indeed the intersection of
the unit disks centered at the actives has interior by the bounding-box
center bound $D/\sqrt2<1$. By
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
its contributing centers are the retained ones, omitting only strictly
intermediate mates in fans; a double support corresponds to a side in
this retained order and occurs at most once per side. The ordinary
sides are unchanged. Other sides are chords of two mates at a common
pivot. Such a chord $c$ is low: the two mates are on the same side
of a diameter of another component by crossing of both spokes, and
if $c\ge1$ the crossed diagonal sum would exceed two across components.
Of the two unit intersections one misses the pivot disk, the other's
pivot distance is
$\sqrt{D^2-c^2/4}-\sqrt{1-c^2/4}<\sqrt{D^2-1/4}-\sqrt3/2$
by strict increase in $c$. This excludes it even at the weak-gap
boundary. Consequently each doubly supported isolate selects an
ordinary side only. With $j_J$ such selections at $J$, there are
at most $n-a+\sum j_J$ unit pairs touching isolates (no cuts).
Richness therefore gives
$$
                    \sum_J S_J\ge\beta+1,\qquad S_J=j_J-b_J.       \tag{1}
$$

Write $F_j,A_j,B_j$ for jumps with $j$ selections and $0,1,2$
missing marks. The only positive scores are $F_2$ (two) and
$F_1,A_2$ (one). Partition the jumps into the $\beta$ segments
between successive multi-edge blocks. Each has one jump, or
two jumps surrounding a single edge. We prove these four exclusions:

1. $F_2$ between two multi-edge blocks.
2. $F_2$ incident to a single edge with nonnegative score on its
   other side.
3. $F_1$ on both sides of a single edge.
4. $A_2$ on one side of a single edge and any positive score
   on its other side.

They make every segment score at most one: a score of two must
be paired with a strictly negative score, and two scores of one
cannot be paired. This contradicts (1), including across the
cyclic seam.

## 2. The four local diagrams

All use eight distinct sites and at least $n-8\ge15$ auxiliaries.
Two specified sites $X,Y$ are always selected isolates. Each sees
all auxiliaries low by its exact two supports and absence of cuts.
There is no such demand for the other anchors. Every other contact
of an auxiliary is allowed to have either high rank or a low rank.

For a single-edge middle block its two outer blocks are distinct
multi-edge blocks. Their **facing terminal edges** (the edges
appearing at the jumps with the middle block) have all four
cross distances low. For $h>3$ there is no jump between them.
For $h=3$ at least one of these outer blocks is a nonstar, so
its two terminal edges are disjoint: they use the two extreme
leaves and their different pivots, even before deleting any
intermediate mates. This prevents marks involving both facing
edges at the third jump. This observation does not say the same
for an edge one step farther inside a block.

Write $L(t)=\sqrt{1-t^2/4}$ and $J$ for positive quarter-turn.
Oriented sides refer to counterclockwise active order after
reflection as necessary. A selected point on a side $AB$ is
$$
                (A+B)/2+L(AB)J(B-A)/AB .
$$
Here and below an unbolded pair in a scalar expression is a length.
Indeed an active mate of a side endpoint is strictly to the left
and at distance $D$ from that endpoint, hence at distance at least
$D-AB/2>AB/2$ from the midpoint; the other unit intersection is
therefore more than one from this mate.

For the first three diagrams the full jump $(W,R)\to(N,S)$
has $WS=NR=1$, $WR=NS=D$. Swapped distances to $W,N$ give
opposite abscissas and equal heights for $R,S$ (same side of
$WN$). Thus with $x=WN,y=RS$,
$$
 \begin{gathered}
   p=xy,\quad H=L(x-y),\quad f=L(x),\quad g=L(y),\\
   W=(-x/2,0),\quad N=(x/2,0),\quad
   R=(y/2,H),\quad S=(-y/2,H),\quad X=(0,f).
 \end{gathered}
$$
Choose the rows so that $WN$ is selected for the third diagram.
For the first two $RS$ is selected as well, so $Y=(0,H-g)$.
In the first two arrange for the two original entries ending the
left multi-edge block to be $(Z,R),(W,R)$. The chord $z=WZ$
is low by the common mate argument. Put
$$
 O(x,y,z)=\frac{z^2}{2D^2}(R-W)+\frac zD L(z/D)J(R-W),
 \qquad Z=W+O(x,y,z).
$$
This follows by $RZ=D$ and orientation $W,R,Z$; the formula
uses the actual $Z$, possibly an intermediate mate. $ZN,ZS$
are low by the unique meeting between blocks. All unlisted
pairs in each diagram are low unless explicitly excepted.

**1. Both blocks multi-edge (cases 0,1).** Use the actual next
entry after $(N,S)$, either $(T,S)$ or $(N,T)$. In the former
case write $c=NT$ and add $O(x,y,c)$ to $N$ reflecting that
offset in the vertical axis. In the latter write $c=ST$ and
add $O(y,x,c)$ to $S$ reflecting that offset in the horizontal
axis. Both constructions are just the preceding chord formula
at the opposite end, and $c$ is low. In particular $ZT$ is
low, as neither this pair nor any other new cross-block pair
can be a mark. In case 0 we can impose $z\le c$ by exchanging
blocks; in case 1 we can impose $x\le y$ by reversing with
$(W',N',R',S',Z',T')=(S,R,N,W,T,Z)$.

**2. One multi-edge block and a single edge (cases 2,3).**
Let $NS$ be the single edge. A nonnegative jump on its far
side supplies either a crossed unit mark or a selection there.
Take as $T$ the new active on this mark, or the selected isolate
itself. Then $T$ has unit distance to $C=N$ or $C=S$ respectively
in cases 2 or 3, low to the other end of $NS$, and low to
$W,R,X,Y$ by the facing terminal observation and exact supports.
$ZT$ is allowed to be unit or low, not a diameter. Put
$A=X$ for $C=N$, $A=Y$ for $C=S$, and $c=AT$. Then
$$
                  T=C+(1-c^2/2)(A-C)+cL(c)J(A-C).
$$
Indeed with $B=W$ for $C=N$ and $B=R$ for $C=S$, the ray
$CA$ is clockwise from $CB$ by $\arccos(BC/2)<\pi/2$.
The condition $BT<1$ puts $CT$ strictly inside the sector of
that half-angle around $CB$. The positive turn from $CA$ is
therefore below $\pi$, proving the sign for both cases.

**3. Two singly selected full jumps (cases 4,5).** Use
$(Z,T),(W,R),(N,S)$, now with $WR$ the single edge and $ZT=D$,
$ZR=TW=1$. The first jump has $z=WZ,\ v=RT=p/z$. Let
$$
 e=\frac{z+v}{2D^2}(R-W)+\frac{L(z-v)}{D^2}J(R-W).
$$
The same trapezoid calculation as above, oriented with $W,R,Z$
positive, gives $Z=W+ze,\ T=R-ve$. The second selection after
$X$ is
$$
 Y=\begin{cases}
     W+ze/2-L(z)Je &\text{on } ZW,\\
     R-ve/2+L(v)Je &\text{on } TR.
    \end{cases}
$$
Here $W,N,T,R,S,Z$ are in cyclic order. In case 4 impose
$z\ge x$ by reversal. In case 5 impose $z\ge y$ since reversal
and row exchange send $(x,y,z,v)$ to $(v,z,y,x)$.

A global angle test is used in these two cases. The turns of the
two displayed jumps are $2\arcsin((x+y)/(2D))$ and
$2\arcsin((z+v)/(2D))$: the successive directed vectors of
length $D$ have differences of norms $x+y$ and $z+v$, and
the turns are in $(0,\pi)$. At least one further jump has turn
at least $2\arccos(1/D)\ge2\sqrt p/D$. The multi-edge blocks
supply at least three original single advances, since there are
at least two multi-edge blocks, one a nonstar. Each advance
turns by at least $2\arcsin(m/(2D))\ge m/D$. These are disjoint
terms in the rolling half-turn. Hence
$$
                   (x+y+z+v+2\sqrt p+3m)/D\le\pi<9818/3125.     \tag{2}
$$

**4. A half-marked double and a positive jump (cases 6,7).**
Orient the $A_2$ jump toward the single edge as $(B,F)\to(P,Q)$
with $BQ=1$, $PF<1$, $BF=PQ=D$, $B,P,F,Q$ counterclockwise.
Its selections $X,Y$ are on $BP,FQ$. In the notation of
[2359 §1](../ten-label-double-selection-order-and-shared-palette-2359/theorem.md)
put $x=BP,\ y=FQ,\ z=p/(xy)$. Ptolemy gives $0<z<1$.
The following formulas from that coordinate calculation use no
palette hypothesis:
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
Here $q_X=QX^2,\ q_Y=BY^2$; the code names $P,B,Q,F$ as
W,N,R,S0 respectively. Convenient squared slots are
$PF^2=1-2xy(gk-ij-z)$ and $XY^2=1+q_Xq_Y/2-2X_2Y_2$.

Every positive opposite jump has a crossed mark and a selection
**with the same new active** $Z$. For $F_1$ use the mark at the
new active involved in its selection, and for $A_2,F_2$ use
the selection at a new active involved in a mark. Thus with
$(A,C)=(Q,P)$ or $(P,Q)$ we have $CZ=1$ and an actual selected
$T$ on the side $AZ$. $ZB,ZF$ are low by the facing terminal
observation. Let $t=AZ$, $b=p/t$. The other endpoint $U$ of
the next diameter gives $D^2\le AZ\cdot CU+AU\cdot CZ\le t+1$
by Ptolemy, so $b\le1$. In either orientation $A,Z,C$ are
counterclockwise. Therefore
$$
 \begin{aligned}
 e&=\frac{t+b}{2D^2}(C-A)-\frac{L(t-b)}{D^2}J(C-A),\\
 Z&=A+te,\qquad T=A+te/2+L(t)Je .
 \end{aligned}
$$
Indeed $e$ is the unit vector toward $Z$ with dot product
$(t+b)/2$ against $C-A$, and $D^2-(t+b)^2/4=L(t-b)^2$.
All remaining pairs to the first six anchors are low.

## 3. Exact common-palette certificate

Use the [verifier](verify.cpp) and [reference output](replay.txt).
It adapts the interval, stabbing and spatial-cover techniques of
[2341](../ten-label-full-diameter-jump-obstruction-2341/theorem.md)
and [2359](../ten-label-double-selection-order-and-shared-palette-2359/theorem.md),
not their finite-palette exclusion conclusions. The continuous
[order lemma of 2359](../ten-label-double-selection-order-and-shared-palette-2359/gradient.md)
is used in cases 6,7 only.

The routines are respectively `multi`, `mixed`, `full`, `asym`.
Their variables are $(x,y,z,c)$, $(x,y,z,c)$, $(x,y,z)$ and
$(x,y,z,t)$ as defined in §2, covered by closed $[1/512,1]$
coordinates except the last family's $z\in[0,1]$. Bisect all
coordinates with shared endpoints down to depth 14. Enforce
$p\le.255$, the indicated symmetry restrictions, $v,b\le1$
where relevant, and (2) in cases 4,5 using a lower bound on $m$.
Actual divisions always have a positive denominator.

Use squared slots for all required low pairs of the eight anchors,
and an additional slot $[1-p,1]$ for $d^2$. In cases 2,3, if
$ZT^2$ could be one, its slot is relaxed to $[0,1]$ (automatically
met). For clarity, in cases 0–3 the first five slots represent
$x,y,XY,WY,RX$. The five from $Z$ are for $WZ,NZ,SZ,XZ,YZ$,
obtained by expanding squared norms; those from $T$ in cases 0,1
are the corresponding reflections. In cases 2,3 the five are the
distances to the six base anchors other than $C$. In cases 4,5
the first four are $x,y,z,v$, then all low pairs touching $X,Y$,
then the four pairs between facing terminal edges. In cases 6,7
use all eight base lows, $AZ,BZ,FZ,XZ,YZ$ and $BT,FT,CT,XT,YT$.
Throughout, each length in such a list means its square in the code.

In cases 6,7 also impose a demand of two different low labels
in the interval hull of each pair of squared slots $(QX,FX)$
and $(PY,BY)$. The cited order lemma gives $QX<FX,\ BY<PY$
on the actual domain $0<x,y\le1,\ 0<z<1$. If the $x,y$ intervals
are strictly separated, add two-label demands for $(x,y)$,
$(QX,BY)$ and $(FX,PY)$: the same lemma gives strict inequalities
within each pair when $x<y$ and the reverse inequalities when
$y<x$. There is no such extra test on touching intervals.

**Stabbing.** Sort by increasing upper endpoint and clip to
$[1/262144,1]$, rejecting empty intervals. Use at most nine
nondecreasing stabs, allowing repeats. For a demand of one or two
on $[l,r]$ continue until that many recent stabs are $\ge l$,
as all previous ones are $\le r$. Append $r$ for the first stab
or $\min(r,4c)$ for subsequent stabs with current last value $c$.
Fail on requiring more than nine stabs or if after $j$ stabs
$4^{9-j}c$ falls below the lower bound for $1-p$.

This is necessary even for overlapping two-label demands. By
induction the $j$-th stab is at least the $j$-th true squared
low label. If we need another stab, fewer than the required one
or two of the first $j$ true labels could be at least $l$.
So the next true label is at most $r$ and (if $j>0$) at most
$4c$. This handles intermediate stabs bridging gaps, and at
the end the ninth true square must be $d^2>1-p$. We do not
charge different demands independently.

**Population.** A lower bound $\eta$ on $m^2$ is the maximum
of $1/262144$ and the outward lower bound on
$(\sqrt{D^2-1/4}-\sqrt3/2)^2$. Reject any primary squared slot
strictly below it. Starting at depth seven take a disjoint list
of primary intervals by earliest upper endpoint, requiring a strict
gap each time. For $k$ disjoint intervals choose one true label in
each, ignoring any second required label in that interval. These
labels are necessarily distinct. Raise $\eta$ also to the lower
endpoint of each such interval $i=0,\ldots,k-1$ divided by
$4^{9-k+i}$, rounding down: in the true palette that label has
at most $9-k+i$ predecessors.

* For $k=9$ try all ordered pairs of the nine rank intervals and
  $1,D^2$ as squared distances $a,b$ to $W,S$ (cases 0–5)
  or $Q,B$ (cases 6,7). These are unit bases. In their orthonormal
  frame the coordinates are $(l,\pm\sqrt{a-l^2})$ with
  $l=(1+a-b)/2$; skip a negative squared ordinate only if strictly
  proved. Try both signs including tangency. Require low intervals
  at $X,Y$ and any rank at the remaining two of the first four
  actives and at $Z$. Each choice accounts for at most one point
  at fixed actual labels; fewer than fifteen choices rules out
  the box.
* Subdivide $[-2,2]^2$ into closed squares. This covers every
  auxiliary by its distance at most $D$ to $W$ in the first three
  diagrams or $Q$ in the last. For every square require all eight
  squared anchor distances compatible with $[\eta,D^2]$, redoing
  stabbing with added low demands at $X,Y$ and at any other
  anchor where neither $1$ nor $D^2$ is possible. Coarser
  tests can omit demands but never add a false one. Merge a
  surviving square into an earlier rectangle if their bounding
  rectangle still has diagonal strictly below $\sqrt{\eta}$.
  If not, create a new rectangle when the side is strictly below
  $\sqrt{\eta}/16$, otherwise subdivide. Thus every rectangle
  has at most one actual site. Reaching fifteen rectangles or
  exceeding 5,000 visits defers the filter; a complete cover
  by fewer than fifteen rejects.
* From depth ten, $k\ge5$, if still necessary repeat that cover
  recording the surviving squares with their rectangle IDs.
  Reaching 64 rectangles, needing more than 1,000 recorded squares,
  or exceeding 20,000 visits defers. Try every nondecreasing tuple
  with repetition of $9-k$ of the sixteen closed bins
  $[i/16,(i+1)/16]$, $0\le i<16$. For each tuple retain a square
  only if every required auxiliary low slot missing all $k$
  intervals meets at least one bin from the tuple. Count distinct
  remaining rectangle IDs. Reject only if the cover completed
  and every tuple has fewer than fifteen such IDs. Indeed place
  the remaining actual labels (after the $k$ choices above) in
  bins, choosing either at common endpoints. Sorting gives a
  single tested tuple used simultaneously by **every** genuine
  auxiliary. A low slot missing all chosen intervals must meet
  one of those bins. Fifteen actual sites therefore require
  fifteen surviving IDs for that tuple. The rule does not
  require different slots to draw from disjoint bins.

**Arithmetic and replay.** Integer endpoints have scale $2^{34}$.
Sums and differences use checked bounds below $2^{61}$, products
all four extrema with signed 128-bit intermediates and outward
C++20 shifts. Positive reciprocal bounds use integer quotients
with the upper enlarged by one grid unit. Roots correct a floating
guess in both directions by exact integer squares, again enlarging
the upper endpoint by one grid unit. Square and root bounds clip
at zero. All stopping caps in the auxiliary filters mean
inconclusive, never rejection. A primary box unresolved at the
terminal depth is counted as open and causes an assertion failure.

```sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify > actual.txt && diff -u replay.txt actual.txt
```

One may instead run each case separately by passing the case
number $0,\ldots,7$ to the executable, concatenating in that order.
The reference run has zero open boxes in every case. This proves
the four required exclusions and hence the theorem.
