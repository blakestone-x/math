# Two diameter components without unit cuts: a small-palette extension

For $n\ge20$ distinct planar sites, normalize the two largest
distinct distances to $D>1$ and one. A distance is rare if it
occurs on at most $n$ unordered pairs. Assume:

* the diameter graph has exactly two nontrivial components;
* no pair of diameter isolates is at distance one (no cuts);
* the minimum distance $m$ satisfies the weak inequality
  $m\ge w=\sqrt{D^2-1/4}-\sqrt3/2$;
* there are at most **nine** distinct distances in total.

**Theorem.** There are two distinct rare distances.

No hull assumption is made. The order-nineteen result
[2314](../n19-two-diameter-components-weak-no-cuts-synthesis-2314/theorem.md)
is not applied to a subset. Instead we prove the following more
specific statements about trees. Say that low distances (those
below one) fit the palette if they belong to a list
$$
 0<\lambda_1<\cdots<\lambda_7<\lambda_8=1,\qquad
 \lambda_{j+1}\le2\lambda_j\quad(1\le j\le7).                 \tag{1}
$$
Under the first three assumptions, for two trees of graph
diameters $t\ge s$ in **edges**, assume (1) in place of the
fourth assumption.

1. For $t\ge3,\ s\ge2$ or $t\ge5,\ s=1$, rank two is rare.
2. For $t=4,\ s=1$, if rank two is rich (not rare), then
   the long tree is a bare path, rank two has multiplicity
   $n+1$, and, provided $1-d^2\le D^2-1$ for the third
   distance $d$, rank three has multiplicity at most **14**.

## 1. Reduction to the two statements

Suppose the theorem fails. By
[2199](../only-low-deficit-diameter-forests-2199/theorem.md)
the graph is a forest, there are at least three distances and
$1-d^2<D^2-1$. The diameter is rare by acyclicity, so every
other length is rich. By
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
each rich distance has next larger distance less than twice
itself. Thus (1) holds: list the at most seven low values
and pad below the minimum by successive halvings if necessary.

If both trees are stars (including a single edge), then
[2215](../two-diameter-stars-all-jumps-2215/theorem.md)
gives two rare distances for any two such stars and any
number of isolates with $n\ge5$. If $t=3,s=1$, the first
tree is a double star: any vertex farther than one step
from the middle edge of a longest path would make a longer
path using the opposite pendant. For a bare four-vertex path
plus any star use
[2244, part 3](../at-most-five-diameter-endpoints-rarity-2244/theorem.md),
which gives two rare distances at every $n\ge19$. For a
double star with at least three pendants in total and at
least one at each pivot, plus a star of any positive size,
[2228](../two-components-double-star-star-no-cuts-2228/theorem.md)
gives rank-three rarity for $n\ge19$ under no cuts,
$1-d^2\le D^2-1$ and rich rank two. These hypotheses hold.
All remaining cases contradict statements 1 or 2.

## 2. Actual unit count

We prove the two statements assuming rank two rich. Use the
rolling diameter order and mark rule of
[1867](../second-distance-occupancy-defect-1867/theorem.md)
and [1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md).
Write $a$ for the number of active sites (diameter endpoints).
Each component forms one block per half-period, with the
coordinates exchanged on passing to the next half-period.
Between blocks are two simultaneous jumps. At a jump
$(W,R)\to(N,S)$ the two ordinary sides are $WN,RS$ and
the possible active unit marks are the crossed legs $WS,NR$.

Suppress strictly intermediate mates in each fan to read
the blocks. These $u$ sites are leaves; in a multi-edge
component the connected nonleaves retain degree two and the
two extreme end leaves give a longest path with them. The
single edge is unchanged. Restoring those leaves repeats
single advances within a fan without changing either
simultaneous jump. A block of graph diameter $k$ has
$\max(0,k-2)$ changes of single-advance type, one possible
mark at each, on the **original** letters. Set
$\beta=1+[s\ge2]$. With $b$ missing internal marks and
$b_1,b_2$ missing crossed legs at the jumps, the original
number of active unit pairs is
$$
                 e=a-u-\beta-b-b_1-b_2 .
$$
Indeed $a-u=t+s+2$, and the four crossed legs are distinct:
the long path has disjoint terminal edges since $t\ge3$.
For the same reason the four ordinary sides are distinct
and low even if the other block repeats one or both endpoints.
They cannot be crossed legs of the other jump.

Two disjoint terminal diameters of the long path and one
diameter in the other component give three directions modulo
$\pi$. The two gaps involving the other component are each
at least $2\arccos(1/D)$, since swapping heads bounds the
norm of the sum of the two suitably oriented diameter vectors
by two. The third gap is positive by crossing, so $D<\sqrt2$.
For $t\ge4$ all three chosen edges induce a matching and the
same bound on all three gaps gives $D\le2/\sqrt3$.

The intersection $K$ of the active unit disks has interior:
the center of a bounding box lies within $D/\sqrt2<1$ of
all centers. By [2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
the retained centers have positive boundary arcs in cyclic
order, and junctions have exactly two tight centers. An
isolate has zero, one or two unit supports. Each double
selects one transition, at most once per transition.
All transitions except the four ordinary sides join mates
at a pivot. Their chord $z$ is low: the mates are on the
same side of a diameter of the other component by crossing
both spokes, and if their chord were at least one, the two
cross-component diagonals would have sum above two.
The unit-circle intersection on the pivot side is at
distance
$$
           \sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<w
$$
from the pivot by strict increase in $z<1$, the other
intersection outside its unit disk. Thus no such transition
can be selected, including at $m=w$.

Write $i$ for unsupported isolates and $j_h$ for the number
of selections at jump $h$. All sites remain in the count.
By no cuts,
$$
 n+1\le e+n-a-i+j_1+j_2,\qquad
 (j_1-b_1)+(j_2-b_2)\ge1+\beta+u+i+b.                   \tag{2}
$$

## 3. Three local exclusions

**Neither jump has score two.** Such a jump has both crossed
legs marked and both ordinary sides selected. Orient it so
the long block ends there, reversing traversal if necessary.
The last diameter has terminal leaf $W$ and pivot $R$;
after exchanging coordinates if needed the successive
original entries are
$$
                      (Z,R),\ (W,R),\ (N,S).
$$
Here $Z$ is the immediately preceding mate and can be a
restored leaf. In cyclic order the five strictly exposed
active sites are $W,N,R,S,Z$ up to reflection. They have
$WR=RZ=NS=D$, $WS=NR=1$, $WZ,WN,RS$ low and $ZN,ZS\le1$.
The actual doubles on $WN,RS$ have precisely their two
indicated supports, hence other active distances low, and
are mutually low by no cuts. This is exactly
[2302, Theorem 1](../n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md):
take these seven and **any twelve** others. Their palette
is (1) together with $D$, with no exclusions for additional
diameter or unit pairs involving those twelve.

This already contradicts (2) for $\beta=2$. Otherwise $s=1$
and $t\ge4$ in the remaining cases. Each score equals one,
$u=i=b=0$, and the unit count equals $n+1$. Each jump has
either both legs and one selection, or one leg and two
selections. There are no omitted leaves.

**One leg and two selections are impossible.** Use the
terminal notation of
[2291, Theorem 2](../six-auxiliary-sites-three-diameter-full-legs-and-weak-no-cut-forests-2291/theorem.md)
in the edge case: the entries around the edge are
$(A,C),(X,Y),(B,R)$ and the long block starts at $(R,B)$
in the preceding half-period. Thus the six letters in order
$A,X,B,C,Y,R$ induce exactly the diameters $AC,XY,BR$.
The table lists readings for the **local** Theorem 1 there,
and the selections triggering them:
$$
\begin{array}{c|c|c}
 \text{cyclic reading or reversal}&\text{selected}&\text{forced low}\\\hline
 C,Y,R,A,X,B & CY,AX,YR & CX,YA\\
 R,Y,C,B,X,A & RY,BX,YC & RX,YB\\
 A,X,B,C,Y,R & AX,CY,XB & AY,XC\\
 B,X,A,R,Y,C & BX,RY,XA & BY,XR
\end{array}
$$
In each row the indicated sides are low and the three
actual doubles are mutually low and see those six letters
at unit precisely on the indicated support pairs. Of the
$n-9$ remaining sites exclude at most the two inward
neighbors of the terminal edges. Any six of the remaining
at least $n-11$ are within one of all six letters and low
to all three doubles (no cuts and no third support).
No mutual low bound is needed among the six auxiliaries.
Thus both selections on one jump and at least one on the
other force both legs on the former low, a contradiction.

**A long path of five or more edges is impossible.** Both
jumps now have both legs and one selection. Write the long
path from one end as $W,R,Z,V,\ldots$ and the edge as $N,S$,
with successive entries
$$
              (Z,V),\ (Z,R),\ (W,R),\ (N,S).
$$
The cyclic order on these letters is $W,N,V,R,S,Z$ up to
reflection. Among them the diameters are $WR,RZ,ZV,NS$;
the unit pairs are exactly $WS,NR,WV$. Indeed $WV$ is the
marked internal position across three path edges, and
$Z,V$ miss the terminal edge at the far end when $t\ge5$,
so $ZN,ZS,VN,VS$ are low. The single selection on this
jump is an actual double on $WN$ or $RS$, with its other
four distances low. This is either mode of
[2309 §1](../three-diameter-one-selected-full-jump-obstruction-2309/theorem.md)
on the seven letters plus any twelve further sites, again
with only the original palette required of the twelve.
This proves statement 1.

## 4. The four-edge path: an order-independent bound

Here $V$ belongs to the other terminal edge, so the last
exclusion must not be assumed. There are seven actives,
two selected ordinary sides (one at each jump), and $n-9$
singles. The path has two internal unit marks across three
edges; all four legs are marked. Assume $1-d^2\le D^2-1$.
Since $D^2\le4/3$ we have $d^2\ge2/3$ and $D^2<1+d^2$.

**Compression.** In each open supporting arc of $\partial K$
keep only the first and last singles, keeping a sole single
once. This loses **no original pair at $d$**. In fact if a
middle single $X$ had a partner $Y$ at $d$, then $Y$ is not
the active center of the arc, since $X$ is unit from that
center. Each bracketing single is within $d$ of $Y$ by no
cuts or its unique support, including zero distance if
$Y$ coincides with a bracket. The support arc has span
less than $\pi$: any other active unit disk cuts its
circle in an arc of span less than $\pi$. A radius-$d$
disk containing the brackets contains the open short arc
between them strictly. Indeed on the unit circle its
condition is a linear dot-product lower bound with strictly
positive threshold since $d<1$, hence it too cuts out a
short arc. This gives $XY<d$, a contradiction. In
particular the argument includes a partner which would
itself be removed. We count the original $d$, without
recomputing ranks or assuming retained unit richness.

We apply the necessary pair tests of
[2296 §§2–3](../n19-weak-no-cut-path-and-star-residual-rarity-2296/theorem.md).
Here are the precise inputs and usage. The active polygon,
$K$, all selections and the ordinary opposite sides are
unchanged; all sides are low and opposite ordinary sides
have the two crossed marks. The remaining isolates lie
on $\partial K$ and are mutually within $d$. There are
at least the two doubles for the midpoint visibility
argument; every active has degree at most two in the
diameter graph, $D(D-1)<1$, and the acute test uses just
$D^2<1+d^2$. Thus the geometric tests there apply without
the original order-nineteen allocation constraint:

* Active targets at $d$ immediately flank the cyclic block
  of active targets at lengths one or $D$. For a single
  this gives the neighbors of its support; for a double
  the outer neighbors of its support pair. For active
  pairs impose the test both ways. The active blocks are
  checked in the replay. For an exterior pin the break in
  ray order is on a side whose endpoints are both strictly
  below $d$, by the actual side comparison in 2296 §2.
* A junction's controllers are the common pivot on a seam,
  and both opposite endpoints on an ordinary side. Give
  each double its controllers and each single the union
  of controllers at **unselected** ends of its supporting
  arc. Two isolates at $d$ must each be supported by a
  controller of the other: the actual or virtual junction
  comparison in 2296 §2 is strict, and a disk of radius
  $d$ containing both endpoints contains the open arc
  strictly. A farther endpoint cannot be selected.
* At each active center the unit partners, listed from the
  successor ray toward the predecessor ray, are the active
  unit at diameter distance from the predecessor, the
  preceding selected junction, the singles in order, the
  following selected junction, and the active unit at
  diameter distance from the successor, omitting missing
  entries. For a candidate $XY=d$ in every such row
  containing $X$, erase entries high (unit or diameter)
  to $Y$. Require $X$ first or last among the remainder,
  first if $Y$ is the predecessor and last if it is the
  successor. This is short-arc clipping and the two
  strict endpoint monotonicities of 2296 §3. Also test
  with $X,Y$ exchanged.

Run **python3 -IB verify.py** with assertions; see
[verifier](verify.py) and [replay](replay.txt).
The path is labeled $0,\ldots,4$ in path order, starting
at $(0,1)$ or $(1,0)$ and advancing the coordinate of the
earlier vertex at each step. The next edge is $(5,6)$
and the return is to the exchanged initial pair. Reading
the two coordinates successively, omitting repetitions,
gives the cyclic numbering used in the replay. Each
orientation has four choices of selected sides. The
compressed counts in the seven open arcs are independently
allowed to be zero, one or two, so there are
$2\cdot4\cdot3^7=17496$ profiles, including a harmless
overcount. The maximum number of candidates is fourteen.
Thus $\mu(d)\le14$ on the original configuration, as
asserted in statement 2. $\square$
