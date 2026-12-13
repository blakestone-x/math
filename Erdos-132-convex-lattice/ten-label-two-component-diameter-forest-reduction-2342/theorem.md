# Ten labels, two diameter components: a no-cut reduction

Let $n\ge21$ planar sites be distinct, with largest distinct
distances $D>1$ and one. A distance is rare if it occurs at
most $n$ times on unordered pairs. Suppose there are exactly
two nontrivial diameter components, no unit pair between
diameter isolates (no cuts), and the shortest distance $m$
satisfies the weak inequality
$$
 m\ge w=\sqrt{D^2-1/4}-\sqrt3/2.
$$

**Theorem.** Suppose the set realizes at most ten distinct
distances in total. Then there are two different rare distances
unless all the following necessary conditions hold.

* The diameter graph outside its isolates is a **bare** path
  of $t\ge4$ edges and a single edge. The diameter is rare,
  the unit distance occurs exactly $n+1$ times, and the third
  distance $d$ satisfies $1-d^2<D^2-1\le1/3$.
* Every path pair three edges apart is unit. In the rolling
  order there are two jumps between the path and edge. At
  each, either both crossed legs are unit and exactly one
  ordinary side is selected, or one leg is unit and both
  ordinary sides are selected. There are no other active
  units. A selection means an actual isolate at distance
  one from the two ends of the side.
* Every isolate has one or two active unit supports; the
  doubles are exactly these selections. All low distances
  (below one) fit the list (1) below.

This is a necessary reduction, not existence of the residual
case. There is no hull-size hypothesis. The local jump input
is [2341](../ten-label-full-diameter-jump-obstruction-2341/theorem.md),
commit **3ba5436a4f457eeccfed02a356b4e291cd6690c3**.

## 1. Topology, marks and scale

Suppose the conclusion of two rare distances fails.
By [2199](../only-low-deficit-diameter-forests-2199/theorem.md)
the graph is a forest, there is a third distance $d$, and
$1-d^2<D^2-1$. The diameter is rare by acyclicity, so all
other lengths are rich. By
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
the next length after a rich distance is less than twice it.
Padding the list below its minimum by successive halvings
if necessary, all low distances therefore fit
$$
 0<\lambda_1<\cdots<\lambda_8<\lambda_9=1,\qquad
             \lambda_{i+1}\le2\lambda_i\quad(1\le i\le8).       \tag{1}
$$

Let $t\ge s$ be the two tree graph diameters in edges.
Two stars (including single edges) are covered by
[2215](../two-diameter-stars-all-jumps-2215/theorem.md)
for $n\ge5$, so $t\ge3$. If $t=3$ and $s\le2$, the long
tree is a double star, since every vertex off the middle
edge must be a pendant at one of its ends. A bare four-vertex
path plus any star is covered for $n\ge19$ by
[2244, part 3](../at-most-five-diameter-endpoints-rarity-2244/theorem.md).
For at least three pendants in total, at least one on each
pivot, plus a star of any positive size, use
[2228](../two-components-double-star-star-no-cuts-2228/theorem.md):
under no cuts, $n\ge19$, rich unit and $1-d^2\le D^2-1$,
it gives rank-three rarity.

Use the rolling order and mark rule of
[1867](../second-distance-occupancy-defect-1867/theorem.md)
and [1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md).
The active sites (the $a$ diameter endpoints) form a strict
polygon. Each tree forms a block of diameters per half-period,
after which the two coordinates are exchanged. There are two
simultaneous jumps between blocks. A jump
$(W,R)\to(N,S)$ has ordinary sides $WN,RS$ and the only
possible marks there (active unit pairs) are $WS,NR$.
Suppress strictly intermediate mates in fans. These $u$
sites are leaves; the connected nonleaves of a multi-edge
block retain degree two and with the extreme end leaves
give a longest path. A single edge is unchanged. Restoration
repeats single advances in a fan without changing either
jump. Thus there are $\max(0,k-2)$ switches of single-advance
type in a block of graph diameter $k$, one possible internal
mark at each on the original vertices.

Write $\beta=1+[s\ge2]$, $b$ for the missing internal marks,
$b_i$ for the missing crossed legs at jump $i$. The two
terminal edges of the long path are disjoint, so all four
crossed legs are distinct and the four ordinary sides are
distinct and low: no ordinary side is a crossed leg at the
other jump. With $a-u=t+s+2$, the actual active unit count is
$$
                     e=a-u-\beta-b-b_1-b_2 .
$$

Here $D\le2/\sqrt3$. To see this, for two disjoint
diameters bounding a projective gap $g$ (directions modulo
$\pi$), orient them at angle $g$. The norm $2D\cos(g/2)$
of their sum is at most the sum of the two swapped lengths.
For $t\ge4$ take the two terminal edges of the long path
and any diameter in the other component. They induce a
matching, so all three gaps are at least $2\arccos(1/D)$
and sum to $\pi$. For $t=s=3$ take all four terminal edges.
At least two gaps are cross-component, each with the same
lower bound. All other gaps are at least
$2\arccos((1+1/D)/2)$ since at most one swapped pair can
be a diameter (no four-cycle). At $D\ge2/\sqrt3$ the first
bound is at least $\pi/3$ and the second strictly above
$\pi/6$, impossible.

## 2. Isolates and the forbidden high score

The intersection $K$ of the active unit disks has interior:
the bounding-box center lies within $D/\sqrt2<1$ of each
center. By [2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
the retained centers give positive boundary arcs in cyclic
order and every junction has exactly two tight centers. Thus
each isolate has zero, one or two supports; a double selects
one transition, at most once per transition.

Apart from the four ordinary sides, transitions join mates
at a common pivot. Their chord $z$ is low: both mates are
on the same side of a diameter in the other component by
crossing both spokes. If their chord were at least one, the
two crossing diagonals of those four sites would sum to
more than two, impossible across components. Of the two
unit-circle intersections only the one on the pivot side
can be in the pivot disk, and its distance from the pivot is
$$
              \sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<w
$$
by strict increase in $z<1$. This rules out a selection
there, even at $m=w$.

Write $i$ for the unsupported isolates and $j_l$ for the
number of selections at jump $l$. With no cuts, counting
on the **original** set gives
$$
 n+1\le e+n-a-i+j_1+j_2,\qquad
 (j_1-b_1)+(j_2-b_2)\ge1+\beta+u+i+b.                         \tag{2}
$$

Neither jump can have score $j_l-b_l=2$. Indeed orient
the list with the long block ending there, reversing and
exchanging coordinates as needed. The consecutive original
entries are
$$
                    (Z,R),\quad(W,R),\quad(N,S).
$$
Here $W$ is the terminal leaf, $R$ its pivot and $Z$ the
immediately preceding mate, possibly a restored leaf.
The five sites occur in cyclic order $W,N,R,S,Z$ up to
reflection. Their diameters are $WR,RZ,NS$. The crossed
units are $WS,NR$, and $WN,RS,WZ$ are low. Crucially,
**both** $ZN,ZS$ are low. Neither belongs to this jump;
for $t\ge4$ the letter $Z$ is not on the opposite terminal
edge, being either a restored leaf or two steps in from
$W$. For $t=s=3$ neither $N$ nor $S$ is on the opposite
terminal edge of its own block. Thus the other jump cannot
mark either pair. The two selections at $WN,RS$ have no
third support and see one another and **all** remaining
sites at low distances by no cuts and the support count.
Any fourteen of the $n-7$ other sites now give the
contradiction of 2341, with the original palette (1).

Each score is therefore at most one. By (2), $\beta=1$,
both scores equal one, $u=i=b=0$, and the unit count is
exactly $n+1$. This forces $s=1,\ t\ge4$ and the stated
two possible jump modes. On the bare path the switches
are precisely all three-step marks, as claimed. $\square$

**Local scope.** The same score-two exclusion applies
independently to a forest with at least three nontrivial
components at any jump bordering a block of graph diameter
at least two, under (1), $m\ge w$, $n\ge21$ and no cuts.
Take one diameter per component in any three for the scale.
The two blocks at the jump meet only there, so $ZN,ZS$
cannot be marked elsewhere, nor are the two ordinary sides
marked; the unit-arc argument and the fourteen auxiliaries
are unchanged. This observation does not price a jump
between two single edges or supply a theorem for the
whole multi-component case.