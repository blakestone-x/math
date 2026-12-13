# A retained seven-letter diameter path with one or two fan insertions

**Theorem.** Suppose the diameter graph of nineteen distinct
planar sites has one nontrivial component, a tree on $a=8$ or
$9$ vertices. Prune the strictly intermediate diameter neighbors
in each original fan, leaving a path of order seven. Normalize
the second-largest distance to one, write $D$ for the diameter
and $m$ for the minimum distance, and assume
$$
  1<D,\qquad m<w:=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Suppose no unit edge joins two diameter isolates. Then at least
two distinct distances each occur on at most nineteen unordered
pairs.

No hull size is specified. We screen the case $m\le D-1$ before
using the sharper turn bounds that require a lower bound on
$m$. In particular, an original fan may have several leaves and
a minimum edge between them. The case with one inserted leaf in
a terminal fan needs a separate three-word interval test.

## 1. The original marks and split turns

Suppose not. The diameter occurs $a-1$ times, so every other
distance occurs at least twenty times. There are exactly nine
lengths by the [order-nineteen reduction through 1016](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/notes/Fathom-proof-batch-2026-12-11-1016utc.md).
Thus the seven lengths strictly below one (called *low*) and
one comprise a palette with successive ratios at most two by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md);
in particular $m\ge1/128$.

Let $p=D^2-1$, $\sigma=D-1$ and $u=a-7$. The original active
vertices (diameter endpoints) form $A$. The isolates are inactive,
mutually low by hypothesis and within one of every site. Those
with unit support form $B$, the rest $I$, of sizes $b=19-a-i$
and $i=|I|$ respectively. All supports are active.

Use the [pruning of 1964](../diameter-matching-support-budget-1964/theorem.md),
the [jump order of 1867](../second-distance-occupancy-defect-1867/theorem.md)
and the [unit disk facts of 2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md).
The exact lists we need are as follows.

* Write the retained path $P_1,\ldots,P_7$, or just $1,\ldots,7$.
  Its cyclic order is $1357246$ up to reversal (the odd and even
  rows advance alternately along the diameter run). The removed
  vertices are leaves. The checker inserts them as letters
  $0$ and, if applicable, $-1$, at a nondecreasing list of
  pivots in $2,\ldots,6$, with repetitions allowed. At pivot
  $j$ insert them between $j-1$ and $j+1$, in fan order.
* Marks (original active unit pairs) can only be $17,26$ and
  the four actual hinge candidates at $j=2,\ldots,5$. For the
  hinge across $j,j+1$ use as one endpoint the fan neighbor
  at $j$ immediately before $j+1$, and as the other the fan
  neighbor at $j+1$ immediately after $j$. These are $j-1,j+2$
  unless an insertion changes them. This is the ordinary jump
  and the unlike consecutive single steps of the active mark
  rule of 1867. Let $e$ be the number of marks.
* Each inactive site has at most two supports. The unit-disk
  intersection has interior since it contains at least ten
  distinct points. Its positive arcs correspond to the retained
  sites and occur in their cyclic order (the opposite normal at
  a contact strictly exposes its center among the active sites).
  Hence the possible double supports are the ordinary transitions
  $16,27$ and the seams $(j-1,j+1)$ at $2\le j\le6$.
  Their chords are low by the preceding lists. Each can be
  occupied only once since the two intersections of two unit
  circles at low separation are farther than one apart.

Let $S$ be the set of occupied seam indices, $s=|S|$ and $o$
the number of occupied ordinary transitions. Unit richness gives
$$
          20\le e+b+s+o,\qquad s+o\le b.                     \tag{1}
$$
All counts are on the original nineteen sites.

The retained turns $x_j=\angle P_{j-1}P_jP_{j+1}$ lie in
$(0,\pi/3)$ with chord $z_j=2D\sin(x_j/2)$. On a three-edge
path with consecutive turns $x,y$ the free ends have squared
distance $D^2-H(x,y)$, where
$$
       H(x,y)=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2)\ge p .
$$
This follows by expanding the alternating sum of the three
oriented diameter vectors. It holds both for retained hinges
and, with the last subturn at $j$ and the first at $j+1$,
for actual hinges. Equality means a mark. The function increases
strictly in each argument by the sign of $\cos(x+y/2)$ and its
reflection.

We use only the local arguments in
[2218](../strict-gap-connected-nonagon-single-level-2218/theorem.md)
(C), [2230's local analysis](../n19-h9-connected-nine-active-strict-2230/mixed.md)
(P), and [2226](../n19-h9-connected-high-occupancy-strict-2226/theorem.md)
(T), not any nine-hull occupancy conclusions.

Write $\tau=\arccos((1+1/D)/2)$ and $\psi=\arccos(1/D)$.
As in P §1 a pair of turns on a three-edge path satisfies
$xy\ge\tau^2$: by log concavity of sine in log argument and
AM–GM, $H(x,y)\le H(\sqrt{xy},\sqrt{xy})$, while
$H(\tau,\tau)=p$. In the projective diameter order the sum of
the retained turns is at most $\pi-2\psi$; the turn reversing
the first oriented edge across the ordinary jump is at least
$2\psi$ by exchanging heads (both lengths at most one).
The order follows from exposure of the heads, using the fan
order at shared heads. The five retained turns alone contribute
at least $2\sqrt6\,\tau$: the product of the odd and even
position sums has four terms at least $\tau^2$ each and two
more with product at least $\tau^4$. Hence $D<1.2$.

Apply the **local claim** of
[1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md).
For six cyclic letters $B',P',K',F',Q',O'$ with diameter pairs
$B'F',P'Q',K'O'$, occupation of all three pairs $B'P',F'Q',P'K'$
by doubles forbids marks $B'Q',P'F'$. The hypotheses hold:
$D\le6/5$, low chords, required palette, and any ten inactive
sites including the doubles are mutually low, within one of
all six and the doubles have precisely their indicated supports.
Extra diameters are allowed among the six. The checker tries
all six-letter readings in both directions on the **original**
cyclic order, and all placements of marks, doubles and $i\ge0$
satisfying (1). It obtains $i\le2$.

## 2. Entering the strict scale

Let $v$ count the distinct split pivots among $3,4,5$, and
$\varepsilon$ the number of active minimum edges. The local
[2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
argument applies since $D<5/4$ and the diameter graph is a
forest: active pairs are longer than $w$ except possibly leaves
sharing a mate, and each active site has at most one inactive
minimum neighbor. Within a fan, only consecutive leaves can
have minimum separation. Thus $\varepsilon\le u-v$ and the same
bound holds for all active pairs at most $w$ once $m\ge\sigma$
(since $w<2\sigma/\sqrt3$ and the short fan has span below
$\pi/3$, a chord skipping a leaf is at least $\sqrt3 m$).

Suppose $m\le\sigma<.2$. Mixed minimum pairs (active-inactive)
require equality and then a leaf, by the triangle inequality on
each mate ray, so at most $2+u$ occur. Every unit support of
$X\in B$ gives the outward normal $X-U$ exposing $X$ among
**all** inactive sites by
$$
            (X-U)\cdot(X-Y)\ge |X-Y|^2/2 .
$$
The degree-three exclusion inside $B$ in P §3 holds already
with $D+m<1.4<\sqrt2$: three neighbors in an open semicircle
have two gaps of at least $60^\circ$ each, so the middle
normal comes within $60^\circ$ of the reversed normal at $X$,
whereas neighboring normals have difference at most $D+m$.
Also any $I$ point has at most three minimum neighbors in $B$:
their normals differ pairwise by at most $D+2m<1.6<\sqrt3$,
so fit in one arc shorter than $120^\circ$. As in the first
angular-cell test of P §4, each normal strictly prefers its own
ray from the $I$ point, hence four neighbors would require
traversing two whole cells of width at least $60^\circ$ each.
But on every first-screen mask the checker verifies
$$
     \mu(m)\le b+3i+\binom i2+2+u+(u-v)<20 .
$$
This proves $m>\sigma$.

Restore one inserted leaf, ignoring any other insertion solely
for the angle bound. The five turns become six, with the product
inequality valid within each of the groups on the two sides of
the split. They contribute at least the following (P §1):
$$
\begin{array}{c|c|c}
\text{pivot} & \text{lower bound} & \text{result after adding }2\psi\\
2,6 & \sigma/D+2\sqrt6\,\tau & D<1.174\\
3,5 & 6\tau & D<1.144\\
4 & 4\sqrt2\,\tau & D<1.160 .
\end{array}
$$
The singleton contributes more than $\sigma/D$ by its chord;
three consecutive terms cost at least $2\sqrt2\,\tau$ by
bounding both outside terms from the middle one. The checker
certifies these and the earlier $1.2$ test by rational cosine
bounds. In particular $m<w<.1962$.

For every diameter there is another diameter with both ends
within one of both its ends: discard their path indices and
path neighbors (for a split leaf, discard its pivot and both
path neighbors); some adjacent pair remains. Thus C §2's cap
bound (1) holds with the convex hull of the inactive sites.
For a common unit point at distance $t$ from a point of that
hull, contract the witness diameter about the common point by
$1/(1+t)$; its ends were within one of the entire inactive hull,
so enter the three unit disks, giving $D/(1+t)\le1$.

Now C §5 gives just one level at most $w$. More explicitly:
each inactive site is within $w$ of at most one retained active
by the common-mate cosine bound, the preceding cap test for
diameter-linked mates and Ptolemy otherwise. Each removed leaf
has at most two such inactive neighbors by the short cone there,
using $m>\sigma$. The short graph on the inactive sites is planar
since $w<\sqrt2m$, with $B$ strictly exposed, so triangulation
bounds its size by $2b+3i-3$. Including the mixed and active
contributions gives at most
$$
       2b+3i-3+(b+i)+2u+u=33+i<40 .
$$
Thus every selected seam is at distance
$\sqrt{D^2-z_j^2/4}-\sqrt{1-z_j^2/4}\in(\sigma,w)$ from
its pivot (perpendicular bisector; the other intersection is
too far). This distance must equal $m$ and all selected turns
have a common value $\lambda$ by strict monotonicity.

## 3. Incidence constraints

With the scale and cap just established we may use P §§2–6.
Here are the inputs and counts explicitly. Let $F$ be the
number of minimum pairs between $A$ and $B$, calling the
corresponding sites of $B$ attached. Put $\alpha=a-F$.

* By P §2 the active-inactive minimum pairs form a matching;
  if a site in $B$ is attached, all its supports are diameter
  mates of the attachment. This uses $m>\sigma$ and the
  common-mate and cap comparisons above, with strict $m<w$
  even for siblings. Neither ordinary double can attach, as
  its two supports have path difference greater than two.
* By P §§2–3 the minimum graph on $B$ consists of $k\ge1$
  paths, counting isolates. Indeed $b>0$ by (1), and the
  one-step cap comparison prevents adjacent sites having
  diameter-separated supports. A minimum cycle's consecutive
  normals thus differ by at most $1+m$ and turn by less than
  $1.283$ radians. The opposite directions expose their centers
  in weak cyclic order, so the perimeter through those centers
  is at most $\pi D$, but P §3 gives the contradictory lower
  bound $.932(2\pi)-11(.1962)>\pi D$.
* By P §4 each point in $I$ has at most three minimum
  neighbors in $A\cup B$, and two points saturated at three
  cannot be minimum neighbors. This uses only the exposing
  normals against all inactive sites, active mate rays, matching,
  and $D<1.174,\ \sigma<m<w<.1962$. Since $i\le2$ the
  internal minimum pair, if any, costs at least one missed
  neighbor. Thus
  $20\le\varepsilon+F+b-k+3i$.
* Any attached minimum neighbor in $B$ of a seam site must
  attach to a leaf sharing a mate with that seam's pivot
  (P §5). This uses support transfer, the tree, cap and scale
  above, not the number of hull vertices. In particular no
  two seam sites are minimum neighbors. Each slot (seam,
  common mate) supplies at most one incidence by the short
  unit arc starting at the seam. For pivot $P$ and leaf $Q$
  in a used slot, P §5 (4) also gives
  $PQ/m\le D+z$ with $z=2D\sin(\lambda/2)$.

In the two path incidences per seam at most $2k$ are missing,
at most $2(b-F)$ use unattached neighbors, and the slots supply
at most
$$
 L=[3\in S]+[5\in S]+
  \sum_{j\in\{3,4,5\}\ {\rm split}}\big([j-1\in S]+[j+1\in S]\big)
$$
others: the first two terms refer to leaves at the terminal
fans, even if those fans have extra leaves. Consequently the
checker requires
$$
  \max(0,a-b+o)+1\le\alpha+k\le C_*:=2i+u-v-1,\qquad
  2s\le2(C_*+b-a)+L.                                        \tag{2}
$$
The output splits the surviving masks into the following cases.

## 4. Two insertions, or a single insertion with two unsupported sites

When $u=2$, all surviving masks have $e=6$, $o=1$, $s=3+i$
and $3,5\in S$. A split among $3,4,5$ forces a four-run of
selected turns in these masks. This is impossible by T §3.1.
For the precise local use: a selected triple makes both retained
hinge chords low by the six-letter test of T §2 (use the sixth
path letter on either available side), even if the actual hinge
uses a leaf. The two retained step-four chords in a four-run
cannot both be marked, since only 26 is eligible. Thus T's
four-run palette calculation uses six retained letters, their
actual inward projections at the four selected pivots, and in
the equality case one further turn with the projective bound
above. This uses no count of supporting centers or inactive
hull vertices.

If all insertions are terminal, (2) is tight:
$2s=6+2i=2(C_*+b-a)+2$. Both terminal slots are used.
Here is the terminal calculation of
[2230 §4](../n19-h9-connected-nine-active-strict-2230/theorem.md).
Put $\rho=x_4$. The ordinary mark 26 and the marked inner
hinge with turns $\lambda,\rho$ give
$$
        1=2z\cos((\lambda+\rho)/2),\qquad
        p=H(\lambda,\rho)=2D\sin(\rho/2).
$$
For the first identity add the two length-$z$ steps from
2 to 4 to 6 whose angle of turn is $\lambda+\rho$.
At pivot 2 the last subturn equals $\rho$ by its actual
hinge equality with $\lambda$. Thus every leaf there has
distance at least $p$ to 3. Its used slot would require
$$
      D+z\ge p/m=m+2\sqrt{1-z^2/4}.
$$
Since $D-m<1$, this forces $z>(\sqrt7-1)/2>.82$.
But $p<.38$ gives $\rho<.4$, whence
$\cos((\lambda+\rho)/2)>.74$ and $z<.68$, impossible.

When $u=1$ and $i=2$, the four masks have the split at
$t=3$ or 5, both adjacent hinges marked and the triple
$t-1,t,t+1$ selected. Its split subturns are equal by
strict monotonicity. This is exactly the eight-low-length
contradiction in T §3.2: the two adjoining retained hinges
are low as above, the inserted chord to either extreme is
above $w$ by the nonleaf condition, and the projections used
there are the actual three seam sites. No further incidence
assumption is needed.

## 5. One insertion and one unsupported isolate

These are all remaining masks. Write 0 for the split leaf.
First take its pivot $t\in\{3,4,5\}$. Now $u=v=1$ and
$C_*=1$, hence $F=8$ and $k=1$. Each active site attaches
to a distinct position of the single ten-site minimum path
in $B$. For positions $l,j$ the corresponding active sites
are at distance at most $(2+|l-j|)m$ along this path.

At $t=3,5$ the sharper bound $D<1.144$ gives $7m<D$ and
$6m<1$. At $t=4$, $D<1.16$ gives $6m<D$ and $5m<1$.
Use that $w/D$ increases and square the endpoint comparisons.
Thus active diameters require position differences of at least
6 or 5 respectively, and marks at least 5 or 4. Two selected
pivots must be at least two steps apart by the seam exclusion.
Trying all injections (routine **zig** in the checker) rules
out every one of the 82 masks. This includes the position
of 0 and uses exactly its original diameter and any incident
original marks.

Finally suppose the split is terminal, reversing the path if
necessary so $t=2$. Every surviving mask has $17,26,04$
marked and $2\in S$. Put $x=\lambda$; the subturn at 2 used
by 04 is a proper part of $x$.

* For $e=6$ the turns at 3 through 6 alternate by strict
  monotonicity of $H$. The turn at 4, hence at 6, equals the
  proper subturn at 2 and cannot be selected. This excludes
  ten masks. In the rest $S=235$, giving retained turn word
  $xxyxy$, with $y$ that proper subturn.
* For $e=5$ there are exactly two possibilities. At $S=2346$
  the missing mark is 25. The marked hinges 04 and 36 imply
  that the turn at 5 is that same proper subturn $y$, giving
  $xxxyx$. At $S=2356$ the missing mark is 47. The marked
  hinges 04 and 25 similarly give $xxyxx$.

Thus $0<y<x$ and $H(x,y)=p$ throughout. We use only the
seven retained letters, the seams at all the $x$ turns and
the **original** unit and diameter values in the final test.

## 6. Exact palette certificate

For this calculation alone rescale the diameter to one. Put
$t=\tan(x/4), u=\tan(y/4)$; the entire range lies in
$0\le u\le t\le9/32$ since $x<\pi/3$. Write
$$
      h_0=8\sin(x/2)\sin(y/2)\cos((x+y)/2),\qquad L=1-h_0 .
$$
By the marked hinges $L=1/D^2$ (the rescaled unit squared);
we have $L>.850^2$ and $h_0>1/110$ since
$p>\sqrt3m\ge\sqrt3/128$. The rescaled minimum is
$$
       m/D=\cos(x/2)-\sqrt{\cos^2(x/2)-h_0}.
$$
Start at $0,1$ in complex coordinates. On each turn $v$
rotate the preceding step by $\pi+v$. At a selected pivot
subtract $(m/D)\exp(iv/2)$ times the preceding step from
that pivot to obtain its seam site: the opposite preceding
step rotated by $v/2$ points down the inner bisector. Reflection
does not affect distances.

The standard-library checker covers the entire starting square
by alternating closed bisections. For an interval of quarter-angle
tangents, the half-angle cosine and sine are ranged by monotonicity
of $(1-t^2)/(1+t^2)$ and $2t/(1+t^2)$. All interval endpoints
use integer units $2^{-40}$, rounding outward in products and
square roots; a negative radicand portion may be clipped to zero
since feasible radicands are nonnegative. A box stops only if:

* order or the preceding scale inequalities fail;
* the squared length of 17 or 26 cannot equal $L$;
* eight pairwise disjoint positive squared-distance intervals
  are found below the lower endpoint of $L$, using only the
  active points and the three or four selected seams. The checker sorts
  by upper endpoint and requires strict separation.

The words use 1 for $x$ and 0 for $y$. The three covers close
at depths at most 15, 25 and 15 respectively, with both sides
of every bisection including the common endpoint. Any unresolved
box fails the run. Eight such distances are impossible by the
seven-low-length palette. This proves the theorem. $\square$

Run `python3 -B verify.py` with assertions and compare `replay.txt`.
The mask and injection tables are necessary-condition filters,
not a count of realizable configurations.
