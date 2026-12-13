# Nine active sites, a long diameter tree and no cuts at order nineteen

**Theorem.** Let a planar set of nineteen distinct points have a
single nontrivial diameter component, a tree on nine vertices.
Remove the strictly intermediate diameter neighbors in each
original fan, retaining its extreme neighbors. Suppose the
remaining active path has order $r\ge8$. Normalize the second
length (second largest distinct distance) to one, and write
$$
       D>1,\qquad p=D^2-1,\qquad \sigma=D-1,\qquad
       w=\sqrt{D^2-1/4}-\sqrt3/2
$$
for the diameter and associated parameters. Suppose no pair of
diameter isolates is at unit distance, and the minimum distance
$m$ satisfies $m<w$. Then at least two distinct positive lengths
occur on at most nineteen unordered pairs each.

There is **no hull-size hypothesis**. The proof uses a local
six-letter test, a minimum-incidence count, and a separate
seven-length obstruction for a maximally marked nine-letter path.
It does not assume that the third length must be rare.

## 1. Letters, contacts and the first screen

Suppose not. The diameter occurs eight times, so every other
distance occurs at least twenty times. There are exactly nine
lengths by the [order-nineteen reduction through 1016](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/notes/Fathom-proof-batch-2026-12-11-1016utc.md).
Thus the seven lengths strictly below one (called *low*) and
one comprise a palette in which successive ratios are less than
two by [1319](../rich-planar-distance-sharp-gap-1319/theorem.md).

Let $A$ be the nine diameter endpoints. The ten other sites are
called inactive; they are mutually low by hypothesis and within
one of every site. Let $B$ be those with at least one unit
neighbor, $I$ the remainder, $b=10-i$ and $i=|I|$. Every unit
support of a member of $B$ lies in $A$. We use the
[pruning of 1964](../diameter-matching-support-budget-1964/theorem.md),
the [jump order of 1867](../second-distance-occupancy-defect-1867/theorem.md)
and the [unit disk facts of 2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md).
Here is the resulting full list of positions.

* In path order the retained letters are $1,\ldots,r$,
  $r=8,9$. Their cyclic order is the odds increasing then
  the evens increasing, up to reversal. In fact in the oriented
  diameter list the single run advances the odd and even rows
  alternately after pruning; call the last odd and even $g,h$.
  If $r=8$ there is one additional active leaf $0$ at some
  $t=2,\ldots,7$; insert $0$ between $t-1,t+1$ in the cyclic
  order. If $r=9$ put $t=0$ and use no extra letter.
* Marks (active unit pairs) can only be $1g,2h$ and the
  $r-3$ hinge candidates indexed by $j=2,\ldots,r-2$:
  $$(j-1,j+2),$$
  replacing the first index by $0$ for $t=j$ and the second
  by $0$ for $t=j+1$. This is the active mark rule of 1867:
  the one simultaneous step supplies the ordinary pair of
  candidates, and each unlike successive pair of single steps
  uses only the immediately incident fan edges. Write $e$ for
  the number of actual marks.
* Each inactive site has at most two supports. The unit disk
  intersection has interior since it contains ten distinct
  points. Its positive arcs correspond to the retained sites
  by 2255 §2 and occur in their cyclic order: the opposite
  normal at a contact strictly exposes its center among the
  active sites. A double (two supports) is thus at one of
  the $r$ transitions:
  $$
        (1,h),(2,g);\qquad (j-1,j+1),\quad 2\le j\le r-1 .
  $$
  The first two are ordinary; the others are seams at the
  indicated pivot $j$. All transition chords are low by the
  mark list and diameter list. A support pair cannot be used
  by two doubles since its two unit-circle intersections are
  farther than one apart. Let $o$ count occupied ordinary
  transitions and $S$ be the set of occupied seam pivots.
  Put $s=|S|$ and $J=s+o$.

Throughout the counts are on the original nineteen points,
not on a pruned configuration. Unit richness gives
$$
                     20\le e+10-i+J,\qquad J\le10-i.        \tag{1}
$$

Write $\theta_j$ for the angle at $j$ between its two path
mates. All these turns lie in $(0,\pi/3)$ and
$z_j=2D\sin(\theta_j/2)$ is the corresponding seam chord.
For consecutive turns $x,y$,
$$
                 H(x,y)=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2)
                        \ \ge\ p.                          \tag{2}
$$
Indeed the three-edge endpoint distance squared is $D^2-H$,
by expanding the alternating sum of the oriented diameter
vectors. Use the incident subturns at a split for the actual
hinges; equality means a mark. $H$ increases strictly in each
argument by the sign of $\cos(x+y/2)$ and its reflection.
These facts apply equally to retained turns ignoring the split.

We explain carefully which *local* steps of earlier hull work
will be used. Denote
[2218](../strict-gap-connected-nonagon-single-level-2218/theorem.md)
by C, and [the local proof in 2230](../n19-h9-connected-nine-active-strict-2230/mixed.md)
by P. We do not use their nine-hull center counts, occupancy
conclusions or bounds on $i$.

* By P §1's six-turn argument, $D<1.174$ and $w<.1962$.
  Namely $xy\ge\tau^2$, $\tau=\arccos((1+1/D)/2)$, in (2)
  by log concavity of $\sin z$ in $\log z$ and AM–GM,
  since $H(\tau,\tau)=p$. Orienting the ordered diameter
  vectors from one parity row to the other gives total turn
  $\pi$ through the ordinary step that reverses the first edge.
  This is the order of exposed ends; at shared ends use the
  order of the mate fan. The ordinary turn is at least
  $2\arccos(1/D)$ by exchanging the two heads (both swapped
  lengths at most one). Thus the first six turns alone give
  $6\tau+2\arccos(1/D)\le\pi$, impossible at $D=1.174$
  and above, as in P. Also $w<2\sigma/\sqrt3$ by
  $p=w^2+\sqrt3w$.
* Every diameter $UV$ has a disjoint witness diameter with
  ends within one of both $U,V$. In the retained path,
  remove their indices and their path neighbors (for a split
  leaf just the pivot and its two path neighbors); some path
  edge remains. Thus the cap bound C §2 (1) holds for
  $\operatorname{conv}(B\cup I)$: any common unit point of
  $U,V$ is at distance at least $\sigma$ from that hull.
  Indeed the witness ends are within one of each point $Z$
  of the inactive hull by convexity. Contract about the
  common point $Y$ by $1/(1+YZ)$; the ends remain in the
  first two disks and enter the unit disk at $Y$, and the
  three-disk bound used in C gives $D/(1+YZ)\le1$.
* By [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
  active pairs have length above $w$ except possibly leaves
  sharing a mate; its local comparison needs $D<5/4$, a
  forest and no sibling assumption for the nonsibling pairs.
  Thus the number of active pairs at most $w$ is at most
  $\varepsilon=[t=2\text{ or }t=r-1]$. Each active site
  has at most one inactive minimum neighbor by the cone
  calculation there.
* The graph of minimum edges inside $B$ is a disjoint union
  of paths by P §§2 (one-step cap only), 3. To specify the
  transfer: the one-step comparison for $XY=m$ in $B$
  excludes diameter-separated supports by C's cap bound,
  using only $D<1.174$ and $m<2\sigma/\sqrt3$, not
  $m>\sigma$. Each chosen normal $X-U$ from a unit support
  $U$ exposes $X$ among **all inactive sites**. Three
  neighbors inside $B$ are excluded by the middle-normal
  argument ($D+m<1.371$). A cycle's consecutive normals
  have difference at most $1+m$, turns below $1.283$
  radians and sum $2\pi$; the opposite normals expose the
  active support centers in weak cyclic order. Their
  perimeter would exceed $.932(2\pi)-11(.1962)>\pi D$,
  impossible by projection, just as in P. This uses
  $b\le11$, actually $b\le10$ here; no inactive site has
  been assumed strictly inside the active polygon.

Now $b>0$ by (1). If $i=0$, the minimum occurs at most
$\varepsilon+9+b-1\le19$ times, impossible. Hence $i\ge1$.

Apply the **local claim** of
[1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md).
On six cyclic letters $B',P',K',F',Q',O'$ with diameter
pairs $B'F',P'Q',K'O'$, occupation of all three support
pairs $B'P',F'Q',P'K'$ forbids marks $B'Q',P'F'$.
Its hypotheses hold literally: $D\le6/5$, our seven-low-level
palette has the required ratios, the support chords are low
and the ten inactive sites are mutually low and within one
of all six. The three distinct doubles have exactly their
stated supports even amongst all nine active letters.
Other diameter edges among the six are allowed. No use is
made of whether any of the ten are hull vertices.

The checker enumerates all retained paths and leaf positions,
all subsets of the double positions and of the candidate marks,
and all $i\ge1$ obeying (1), discarding violations of this
six-letter test in either orientation. These are necessary
conditions only. The first output table gives $i\le2$ except
possibly $i=3$ with $r=9$. If $m<\sigma$ no active-inactive
minimum edge is possible by the triangle inequality through
a mate. The number of minimum edges is then at most
$$
                  \varepsilon+(b-1)+3i+\binom i2\le19.
$$
Here a point of $I$ has at most three neighbors in $B$ by
the first angular-cell argument of P §4: the normals there
differ by at most $D+2m<2\sin52^\circ$ and cannot traverse
two whole cells. This argument requires no active attachment
and no lower bound on $m$. The displayed bound at $i=3$
uses $\varepsilon=0$. Thus $\sigma\le m<w$.

## 2. Minimum incidence screen

There is a single level at most $w$. Indeed C §5 applies its
short-pair calculation with the cap witness and scale just
checked: any inactive point is within $w$ of at most one
retained active, and the possible one removed leaf has at
most two such inactive neighbors. The former comparison uses
the common-mate cone when there is a shared mate, C §2 (1)
for diameter-linked mates, and Ptolemy for all other mates;
the latter uses $m\ge\sigma$ in the short cone. Internally
on the ten inactive sites all edges of length at most $w$
are planar since $w<\sqrt2m$, and every site of $B$ is
strictly exposed there. Triangulation bounds their number
by $30-b-3$ (collinear case immediate). Adding at most
$10+2(9-r)$ mixed and $\varepsilon$ active edges gives less
than forty. Two low levels are therefore impossible in that
range.

By (1), $J\ge10-e+i\ge3$, so at least one seam occurs.
Each seam site is at distance
$$
                 \sqrt{D^2-z_j^2/4}-\sqrt{1-z_j^2/4}
                      \in(\sigma,w)
$$
from its pivot, by the perpendicular bisector (the opposite
intersection lies farther than one from the pivot).
Consequently $m>\sigma$, and the selected turns have a
common value $\lambda$ by strict increase of this expression
in $z_j$.

Write $k$ for the number of minimum paths in $B$ (isolates
included), $F$ for the number of active-to-$B$ minimum edges,
and $\alpha=9-F$. The following are the local incidence
bounds from P §§2–6, with the loss at $i=3$ stated separately:
$$
 \begin{split}
  k&\ge1,\qquad \alpha\ge\max(0,9-b+o),\\
  \alpha+k&\le2i+\varepsilon-1+[i=3]=:C_*,\\
  2s&\le2(C_*+b-9)+[3\in S]+[r-2\in S]\\
    &\hspace{40mm}+[3\le t\le r-2]\big([t-1\in S]+[t+1\in S]\big).
                                                               \tag{3}
 \end{split}
$$
Here are the deductions and their hypotheses.

* By P §2, minimum edges between active and inactive sites
  form a matching; if a member of $B$ is so attached then
  all its supports are diameter mates of its attachment.
  The proof uses the cap and no-common-mate comparisons
  above, now with $m>\sigma$. Neither ordinary double can
  attach since its two supports have path difference above
  two. Thus $F\le b-o$.
* P §4 gives each point of $I$ at most three minimum neighbors
  in $A\cup B$, with two such saturated points never minimum
  neighbors. These comparisons use only the support normals
  against the inactive set, an active mate for a mixed
  attachment, $D<1.174$, $\sigma<m<w<.1962$, and the matching
  and cap tests above. In particular we use no assertion that
  a point of $I$ is a strict full-set hull vertex. If $M$ is
  the total loss below three and $E_I$ counts internal minimum
  edges of $I$, the nonsaturated points cover those edges.
  Hence $E_I-M\le0$ for $i\le2$, and $\le1$ for $i=3$
  (a triangle needs two covering vertices). Counting at least
  twenty edges against
  $\varepsilon+F+b-k+3i-M+E_I$ gives the second line of (3).
* Count the two path incidences at each selected seam, as
  in P §§5–6. At most $2k$ are missing, and at most
  $2(b-F)$ can go to unattached sites. Any remaining neighbor
  must attach to a leaf sharing a diameter mate with the
  pivot. This is P §5's common-mate and leaf test, using
  only the tree, the support transfer, the one-step cap,
  the equal separation $m$ and the stated scale. There is
  at most one such incidence per seam and shared mate
  (a chord $m$ on the short unit arc starting at the seam).
  Only the terminal mates $2,r-1$ and any interior split
  pivot can have leaves, giving exactly the available slots
  on the right of (3) as upper bounds.

## 3. The two split patterns

The second checker table after (3) has fourteen labeled rows.
Each has $e=r-1$ and $o=1$. For $r=8$ the rows, up to path
reversal, are
$$
 (t,i,S)=(2,1,\{2,3,6\})\quad\text{or}\quad
          (3,2,\{2,3,4,6\}).
$$
All five actual hinges are marked. At $t=2$ turns $3$ through
$7$ alternate between at most two values by strict monotonicity
of (2). Since 3 and 6 are selected, those turns all equal
$\lambda$, as does the complete turn at 2. The hinge on
$2,3$ uses a **proper** subturn at 2, giving $H<p$,
a contradiction.

At $t=3$ both subturns must be equal since turns 2 and 4 are
selected and the adjacent actual hinges both give $H=p$.
Here $b=8$, $C_*=3$, and $2s=8$ forces all four slots in
(3) to be used, including both at 3. But the two seam sites
of 2 and 4 are mirror images about the line through 3 and
its added leaf: their pivot directions at 3 are symmetric,
and their next mates are determined on the reflected sides
by the equal turns, using the path order. The two neighbors
using these slots attach to the same leaf, hence coincide
by the matching. That common neighbor, equidistant from the
seam sites, is on the reflection axis and on the unit circle
at 3 by support transfer; its distance from the leaf is
$\sigma$ or $D+1$, not $m$. This is also the bisected split
test in [2230 §2](../n19-h9-connected-nine-active-strict-2230/theorem.md).

## 4. The unsplit nine-letter path

The remaining six rows have $r=9$ and all eight marks.
Consecutive turns alternate $x,y,x,y,x,y,x$ by (2). Put
$$
   \delta=(x+y)/2,\quad c=\cos\delta,\quad t_0=c^2,\qquad
   X=2D\sin(x/2),\quad Y=2D\sin(y/2).
$$
We have $6\delta<\pi$ by the turn total, so $3/4<t_0<1$.
The odd row has successive chord $X$, the even row $Y$,
each turning by $2\delta$ per step. In detail the path edge
vectors rotate by $\pi+x,\pi+y$ alternately up to reflection,
so the rotation by $2\delta$ carrying the first directed
edge to the third advances both rows by one. The common
rotation center gives radii $X/(2\sin\delta),Y/(2\sin\delta)$.
The two rays from this center to 1 and 2 differ by $\pi+\delta$
up to the same reflection: the successive two-step chord
vectors are sums of two successive path edges, hence their
directions differ by $\pi+\delta$. Thus for odd path
difference $k$ the squared length is
$$
              \frac{X^2+Y^2+2XY\cos(k\delta)}{4\sin^2\delta}.
                                                               \tag{4}
$$
The ordinary marks on $19$ and $28$ give
$$
         X=\frac{\sin\delta}{\sin4\delta}
             =\frac1{4c(2t_0-1)},\qquad
         Y=\frac{\sin\delta}{\sin3\delta}=\frac1{4t_0-1}.
$$
By a marked hinge $p=2cXY$. Equation (4) for $k=1$ is
$1+p=(X^2+Y^2+p)/(4(1-t_0))$. Clearing denominators gives
$$
          4096t_0^6-10240t_0^5+9728t_0^4-4416t_0^3
                         +960t_0^2-80t_0+1=0 .
$$
Writing $u=t_0-3/4$, the left side becomes
$4096u^6+8192u^5+5888u^4+1728u^3+96u^2-44u-5$,
strictly increasing after division by $u^2$ for $u>0$.
The unique admissible root is in $(.8997955,.8997956)$ by
exact substitution. This gives $p<.13(\sqrt3+.13)$ and
$m<w<.13$.

But the seven active lengths
$$
 X,\quad Y,\quad \text{(4) square-root for }7,\quad
 2cX,\quad 2cY,\quad \text{(4) square-root for }5,\quad
 (4t_0-1)X
$$
are strictly in the respective thousandth bins with lower
ends $329,384,490,625,729,784,856$ divided by 1000.
These are realized by the indicated mixed chords or by one,
two or three consecutive steps of a parity row. The checker
uses rational intervals on their squares, replacing
$\cos(k\delta)/c$ by its polynomial for $k=5,7$.
All seven are distinct and low, leaving no place for the
minimum. This last contradiction finishes the proof. $\square$

Run `python3 verify.py` with assertions and compare the output to
`replay.txt`. The mask tests are necessary-condition filters,
not geometric realizability claims.
