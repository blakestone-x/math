# Double selections with ten labels: order tests and a shared palette

Consider a finite set of distinct planar sites, diameter $D>1$,
minimum separation $m$, with
$$
 D^2-1\le .255,\qquad
 m\ge w=\sqrt{D^2-1/4}-\sqrt3/2.
$$
All distances must belong to a common list
$$
             0<\lambda_1<\cdots<\lambda_8<\lambda_9=1<D,
       \qquad \lambda_{j+1}\le2\lambda_j\quad(1\le j\le8).
$$
Call distances below one low. Take six sites $B,P,F,Q,X,Y$.
The first four are in strictly convex position in that cyclic
order up to reversal. Suppose
$$
 BF=PQ=D,\qquad BQ=XB=XP=YF=YQ=1 .
$$
Allow $PF$ to be one or low. Require **every other pair
among the six to be low**, including $XY$. Write $x=BP$,
$y=FQ$.

**Local theorem.** Each of the following is impossible.

* $PF<1$ and $x\ne y$, with at least **fifteen** further sites
  each low to both $X,Y$.
* $PF<1$ and $x=y$, or $PF=1$ with arbitrary $x,y$, with
  a seventh distinct site $Z$ at unit distance from **exactly
  one** of $B,P,F,Q$ and low to the other five of the six,
  and at least **fourteen** further sites each low to both
  $X,Y$.

There is no other condition on auxiliary distances except
membership in the stated palette and separation. In particular
an auxiliary may realize either upper rank at other anchors
or with another auxiliary. We use only the required number
of auxiliaries. No additional $Z$ is required in the first
case. The theorem does not exclude the symmetric or fully
marked pattern without such a $Z$, and is not a global
diameter-forest count.

## 1. Geometry of the four modes

Orient $B,P,F,Q$ counterclockwise by reflection if necessary.
Use the coordinate method of
[1832](../three-diameter-three-junction-mark-obstruction-1832/theorem.md)
but without assuming any of that chart's additional sites.
Put
$$
 p=D^2-1,\quad z=p/(xy),\quad L(b)=\sqrt{1-b^2/4}.
$$
Ptolemy gives $D^2\le xy+PF$, hence $0<z\le1$ and $z<1$
if $PF<1$. If $PF=1$ the swapped $D,1$ distances to the
base $B,P$ give opposite abscissas and equal heights of
$F,Q$ in a frame with origin at the base midpoint, by
subtracting squares and using their common side of $BP$.
Thus the trapezoid is cyclic and $z=1$.

Set $Q=(0,0), B=(1,0)$ so $P,F$ are above that axis. As in
[the order lemma](gradient.md), write
$$
 i=(x-zy)/2,\quad j=(y-zx)/2,\quad
 g=\sqrt{1-i^2},\quad k=\sqrt{1-j^2},\quad f=L(x),
 \quad r=\frac{x/2+i}{f+g},\quad M=\frac{\sqrt{1+r^2}}2 .
$$
Then
$$
 P=(1-xi,xg),\quad F=(yj,yk),\qquad
 X=\left((zy)^2M^2/2,\ (zy/2)(f+xr/2)\right).
$$
The $P,F$ formulas follow from the four distances to $B,Q$.
For $X$ use the left intersection on oriented $BP$, namely
$(B+P)/2+fJ(P-B)/x$ where $J$ is the positive quarter-turn.
Indeed in the base frame a point on the other side at distance
one from both ends misses the $Q$ unit disk: $Q$ lies above
the base and its distance to the midpoint is at least
$D-x/2>x/2$, so its squared distance to the lower choice
exceeds $x^2/4+f^2=1$. The displayed expression follows by
$g-f=(zy/2)r$ and $QX^2=2X_1=(zy)^2M^2$. Reflect in the
vertical line at abscissa $1/2$ and exchange $x,y$ for $Y$,
the left intersection on $FQ$. With subscripts denoting
coordinates, the remaining convenient identities are
$$
 PF^2=1-2xy(gk-ij-z),\qquad
 XY^2=1+QX^2 BY^2/2-2X_2Y_2 .
$$

When a $Z$ is required the following four rows, including
the case without $Z$, suffice.
$$
\begin{array}{c|c|c|c|c}
 \text{mode}&\text{sides}&PF&\text{additional unit}&
                  \text{parameters}\\\hline
 0 &x=y&<1&PZ&(x,z,c)\\
 1 &x=y&<1&QZ&(x,z,c)\\
 2 &\text{any}&1&PZ&(x,y,c)\\
 3 &x<y&<1&\text{none required}&(x,y,z)
\end{array}
$$
Indeed reversal with $B\leftrightarrow Q$, $P\leftrightarrow F$
and $X\leftrightarrow Y$ exchanges the side lengths. It
puts the unequal sides in order in mode 3, and when $x=y$
reduces the four $Z$ anchors to $P,Q$. In the fully marked
case one can also exchange $B,P$ and $F,Q$ simultaneously
and reverse orientation. These permutations are transitive
on the four anchors, so mode 2 suffices. We make no
restriction on which side is longer there.

For anchor $C=P$ put $A=X,\ T=B$; for anchor $C=Q$ put
$A=Y,\ T=F$. Let $c=AZ$ and $E=A-C$. Then
$$
                  Z=C+(1-c^2/2)E+cL(c)JE .
$$
In either orientation $CA$ is clockwise from $CT$ by
$\alpha=\arccos(CT/2)<\pi/2$, by the left intersection
on $TC$. The ray $CZ$ is strictly inside the sector of
half-angle $\alpha$ about $CT$ since $TZ<1$ and $CZ=1$.
So the turn from $CA$ to $CZ$ is positive and less than
$2\alpha<\pi$, as used. The $c$ slot is low. This argument
does not assume that $Z$ is an active vertex.

## 2. Primary slots and distinct-label demands

Cover the closed unit cube in the three indicated parameters.
In mode 3 discard only boxes having $y_{\rm upper}\le
x_{\rm lower}$ for the ordering test. Equality $x=y$ in
a half-marked pattern is addressed only under the separate
hypotheses of modes 0 and 1. Require $1000xyz\le255$ and
form the seven slots for the squared lengths
$$
                  BP,\ FQ,\ XY,\ QX,\ FX,\ PY,\ BY.
$$
Include $PF$ except in mode 2. With $Z$ include $AZ$ and
the four other low distances from $Z$ to the six. The
verifier uses W,N,R,S0 for $P,B,Q,F$ respectively.

Each squared slot must admit a low label in its enclosing
interval. Additionally require **two distinct squared
labels** in the enclosing interval of each of the following
pairs of slots:

* if $PF<1$, the pairs $(QX,FX)$ and $(PY,BY)$;
* additionally in mode 3, $(BP,FQ)$, $(QX,BY)$ and $(FX,PY)$.

Here and below an enclosing interval of two slots means
the interval hull of their two enclosures. The
[separate strict-order proof](gradient.md) proves precisely
the inequalities used for these demands. They do not assume
that all four low contacts have distinct lengths. A label
may serve any number of demands. This remains valid when
two interval enclosures overlap or only touch.

Use the following multi-hit version of
[2341 §2](../ten-label-full-diameter-jump-obstruction-2341/theorem.md).
Clip each interval to $[1/65536,1]$ (an empty result rejects)
and process by nondecreasing upper end. With last stab $c_0$
and previous stab $c_1$, missing stabs interpreted as zero,
a demand of one on $[a,b]$ is met when $c_0\ge a$, and of
two when $c_1\ge a$: all earlier stabs are at most $b$.
If unmet, append $b$ for a first stab or $\min(4c_0,b)$
otherwise. Repeat until met. Reject if more than eight stabs
are needed, or if $4^{9-j}c_0<1$ after $j$ stabs. This last
test allows unused labels and a final ratio step to one.

For any true sorted squared palette $p_i=\lambda_i^2$, the
$j$-th greedy stab is at least $p_j$. Indeed when the next
stab is needed, if the present demand is one we have
$p_j<a$ (or no stab). For demand two, at most one of the
first $j$ true ranks can be at least $a$ since $p_{j-1}<a$
when $j\ge2$. In both cases $p_{j+1}\le b$ is necessary,
and $p_{j+1}\le4c_0$ when $j\ge1$. This proves the induction
even for intermediate bridging stabs. Two stabs with equal
value are permitted by the algorithm; differing indices,
not artificial separation, relax the true strict order.
There is no summation of independent charges for overlapping
demands.

## 3. Auxiliary capacity and shared missing labels

Let $\eta$ be the larger of $1/65536$ and the lower bound
on $w^2$ in the primary box. All actual pair squares there
are at least $\eta$, so reject a primary slot strictly below
it. From the primary list take a disjoint sublist by earliest
upper endpoint, requiring a strict gap to each next interval.
Each interval, including one formed from two slots, contains
at least one low label square. Thus the $k$ disjoint intervals
represent $k$ different labels. It is safe to use only one
of the labels represented by a double demand here.

Let $q=15$ in mode 3 and $14$ otherwise.

**Eight-label circle filter.** At depth at least six if
$k=8$, use those eight intervals and $1,D^2$ as the ten
rank enclosures. For an auxiliary of squared distances
$l,r$ to $Q,B$, its first coordinate is $(1+l-r)/2$ and
the square of its second is $l$ minus that coordinate squared.
Try all ten-by-ten choices and both signs, allowing both
even at tangency. Require the distances squared to $X,Y$
to meet low intervals, and those to $P,F$ and to $Z$ if
present to meet rank intervals. Each surviving ordered
rank pair and sign represents at most one site for the
actual fixed palette. Fewer than $q$ rejects.

**Separate spatial cover.** From depth seven cover potential
auxiliary sites by bisecting both coordinates of $[-2,2]^2$
(sufficient by $Q$ and $D<2$). For a square, compute all
squared distances to the measured sites, rejecting disjointness
from $[\eta,D^2]$ using outward endpoints. Apply the multi-hit
test again with additional low slots for distances to $X,Y$
and to every other measured site for which both high ranks
are excluded. If a high rank is allowed, no new low slot
is required there.

A square of diagonal strictly below $\sqrt\eta$ is merged
into an existing rectangle only when their bounding rectangle
still has diagonal strictly below $\sqrt\eta$. Otherwise a
new rectangle starts if the square side is strictly below
$\sqrt\eta/16$. Subdivide if neither is possible. A completed
cover therefore contains every feasible auxiliary, and each
rectangle accommodates **at most one actual site**, since
$\sqrt\eta\le m$. Reaching $q$ rectangles or exceeding 5,000
visits defers, not rejects. Fewer than $q$ in a completed
cover rejects.

**One tuple for the entire set.** From depth nine with $k\ge4$,
if still unresolved, repeat the spatial cover retaining each
surviving square and its rectangle ID. Exceeding 20,000
visits, needing more than 1,000 squares, or reaching 64
rectangles defers. For each retained square and each additional
low slot that does not meet any of the $k$ disjoint intervals,
record which of the sixteen closed bins
$$
                     [j/16,(j+1)/16],\quad 0\le j<16,
$$
it meets. Check **every nondecreasing tuple** of $8-k$
bins, repetitions allowed. For a fixed tuple keep only squares
for which every such record meets the tuple. Count **distinct
rectangle IDs** having at least one kept square. Reject the
primary box only if the cover completed and every tuple
gives fewer than $q$ IDs.

Indeed, in any true configuration choose a different label
square in each disjoint interval. Put the remaining $8-k$
squared low labels, including unused ones, into bins (either
choice at a common endpoint), and sort the bin indices.
This gives one tested tuple for **all** auxiliaries. Each
forced low contact in a square containing a true auxiliary
either meets a chosen interval or meets one of these very
bins. This holds even if the square overlaps other squares or
is later merged into a larger rectangle. The test never fixes
an exact value within a bin or requires consistent assignments
inside it, which only relaxes feasibility. The $q$ distinct
true sites would need $q$ IDs surviving simultaneously.

## 4. Verification

The [main verifier](verify.cpp) bisects each variable on
closed boxes sharing their endpoints, through depth twelve,
counting unresolved terminal boxes as open. The
[derivative verifier](gradient.cpp) separately certifies
the signs on the closed domain. Both use integer endpoints
in units $2^{-34}$. Sums and differences are exact with
checked magnitudes below $2^{61}$; products take all four
endpoint extrema with signed 128-bit intermediates, rounding
down and up by C++20 shifts. Positive reciprocals use integer
quotients with a one-unit upper enlargement. Roots correct
a floating guess in both directions by integer squares, with
one-unit upper enlargement. Lower bounds on squares and
roots clip at zero. In the circle step a strictly negative
upper bound on a squared ordinate excludes that branch;
uncertain signs retain zero. Rectangles use 128-bit squared
diagonals; the scale permits all stated spatial and primary
bisections. No exclusion uses the accuracy of a floating seed.

Run with GNU C++20, assertions enabled:

    g++ -std=c++20 -O3 gradient.cpp -o gradient
    ./gradient | diff -u gradient.txt -
    g++ -std=c++20 -O3 verify.cpp -o verify
    ./verify | diff -u replay.txt -

The latter accepts an optional single mode index 0 through
3. Concatenate in that order if running separately. The
[main replay](replay.txt) records, per mode, primary leaves
rejected by bounds, multi-stabbing, circles, direct cover
and shared bins in that order, then visits to the two
cover types including deferred calls. In particular the
shared-bin test closes respectively 39, 0, 59 and 309
terminal boxes. All four modes have **zero open**. Together
with the [order replay](gradient.txt) this proves the local
theorem. $\square$