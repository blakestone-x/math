# An octagonal hull with connected diameter endpoints: the weak minimum gap

**Theorem.** Let nineteen distinct planar points have exactly eight
strict convex-hull vertices. Suppose their diameter graph has
exactly one component containing an edge. Scale the second-largest
distance to one, write $D$ for the diameter and $m$ for the minimum.
If
$$
                 m\ge w:=\sqrt{D^2-1/4}-\sqrt3/2 ,
$$
then at least two different lengths occur on at most nineteen
unordered pairs each.

The equality $m=w$ is included. The proof forces a regular nonagon
with one missing vertex as the entire active set before applying
[2224](../regular-path-fourth-distance-rarity-2224/theorem.md).
It does not settle $m<w$.

## 1. Reduction to marked trees

Suppose otherwise. There are exactly nine lengths by the
[1016 distance-count reduction](../../notes/Fathom-proof-batch-2026-12-11-1016utc.md)
and the diameter graph is a forest by
[2199](../only-low-deficit-diameter-forests-2199/theorem.md).
Call the diameter endpoints active. They are strictly exposed by
the disks of radius $D$ centered at their mates. As there are at
least six by [1323](../n19-h8-low-active-reduction-1323/theorem.md),
and six are excluded by [1353](../n19-h8-six-active-complete-1353/theorem.md),
only seven or eight could occur. Both ends of any unit pair of
inactive points would be strict hull vertices, since each would be
farthest from the other, by strict convexity of squared distance.
Thus seven active sites are impossible by
[1324](../n19-seven-active-transfer-1324/theorem.md), which would
force such a pair. All eight vertices are active. No unit pair
joins two of the remaining **eleven** points. The diameter occurs
seven times, so all other multiplicities are at least twenty.

The active tree has graph diameter at least five. Indeed,
[1411](../n19-h8-at-least-four-second-pairs-1411/theorem.md)
gives at least four unit pairs among its vertices, called marks.
A star has at most one, since its leaves lie on a short radius-$D$
arc of span at most one and only the extreme chord can be unit.
For graph diameter three use
[2191](../connected-diameter-double-stars-2191/theorem.md);
for four use [2237, Corollary](../connected-bare-five-vertex-diameter-path-rarity-2237/theorem.md).
In particular there are three disjoint diameters. Two of their
directions, taken modulo $\pi$, differ by at most $\pi/3$. Orient
the vectors accordingly. Interchanging heads shows that their sum
has length at most $D+1$, since two additional diameters would
make a cycle. Thus $\sqrt3D\le D+1$, so $D(D-1)<1$.

Number the vertices $0,\ldots,7$ in cyclic order. At each vertex
discard the strictly intermediate members of its ordered fan of
diameter mates (the order starts after that vertex). The retained
cyclic list is $W$. Call a gap of $W$ a seam if its ends have a
common diameter mate, and ordinary otherwise.

Here are the finite order tests used in this proof. They concern
only necessary masks, not asserted realizations. A reproducible
enumeration is given in [verify.py](verify.py), with
[output](replay.txt); run

~~~sh
python3 -IB verify.py | cmp - replay.txt
~~~

* Take every seven-chord list covering the eight letters and
  connecting them, so it is a tree. Require every two disjoint
  chords to cross by strict diagonal sums, and take one list per
  dihedral orbit. Form $W$. The checker verifies the discarded
  sites are leaves and the nonleaves induce a path or singleton.
  Therefore graph diameter is one plus the number of nonleaves:
  the outer nonleaves can each be extended by a leaf, with two
  leaves in the singleton case. It also verifies that for at
  least two nonleaves, $|W|$ is two plus their number.
* For graph diameter at least five there are ten lists, six with
  $|W|=6$, three with $|W|=7$ and one with $|W|=8$. On each, the
  retained tree is a path and there are exactly two ordinary gaps.
  Take all subsets of nondiameters as candidate marks, subject to
  strict diagonal sums. For disjoint noncrossing mark and diameter,
  both diagonals must be diameters. For two disjoint noncrossing
  marks at least one diagonal must be a diameter.
* On every such mask no seam span is marked (it is not a diameter
  either, by acyclicity), so each seam span is strictly below one.
  There are at most $|W|-1$ marks. There is only one mask with
  seven marks:
$$
\begin{array}{c|rrrrrrr}
\text{diameters}&03&04&14&15&25&26&37\\
\text{marks}&05&13&16&24&27&36&47 .
\end{array}
$$

## 2. Why the weak gap forces seven marks

Let $K$ be the intersection of the unit disks centered at the
active sites. It contains the eleven inactive sites. The midpoint
of any two of these satisfies every disk strictly. Discarded disks
are strict on the entire retained intersection: at a pivot the
extreme mates lie on its radius-$D$ circle within one of a point
of that intersection. Their open short arc is then strictly
within one of it, by circular clipping, and the fan lies on the
closed short arc as all mate chords are at most one.

We include the positive-arc check to justify that only gaps of
$W$ can be selected. For a retained center $Z$ choose a retained
diameter mate $P$. If $Z$ is its unique retained mate then $P$
violates only the disk at $Z$ among retained disks. Otherwise let
$R$ be the other retained mate of $P$ and take
$F=(1-l)P+lR,\ l=1-1/D$. Then $FR=1,\ FP=D-1$ and
$$
 FZ^2=1+lRZ^2>1,\qquad
 FV^2\le 1-l+l^2D^2<1
$$
for every other retained $V\ne P,R,Z$, by $PV\le1$ and
$D(D-1)<1$. Moving the violating point toward the strict midpoint
gives a point of the circle at $Z$ strict in every other disk.

Consequently each retained circle contributes a positive connected
arc, by intersection of short arcs. There are no triple contacts:
the tight normals there would lie in an open semicircle by strict
interior feasibility, leaving an intermediate normal's circle no
local arc. The arcs are in cyclic order of their centers: on an
arc interior at $Z$ the reversed outward normal $Z-X$ at $X$
strictly exposes $Z$ on the retained polygon. The normals of the
convex intersection rotate monotonically. Hence each inactive
site on the boundary has one or two supports (active unit
neighbors), and the double supports are distinct gaps of $W$.

If a double selects a seam of span $x$, its distance to the common
mate is
$$
               \sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.
$$
Indeed all three points lie on the perpendicular bisector of the
span when counting the two possible intersections and the mate;
the farther intersection misses the unit disk at the mate. This
positive difference increases strictly with $x$ and at $x=1$
equals $w$. Thus such a double is impossible for $m\ge w$.

If $i$ of the eleven inactive sites have no unit neighbor, and
$j$ are doubles, the number of unit pairs is $e+11-i+j$, where
$e$ counts the marks. But $j\le2$ and $e\le7$. To reach twenty
requires $i=0,\ j=2,\ e=7$. In particular the seven-mark mask
of §1 is forced.

## 3. The regular nonagon

Write the path in order as $(v_0,\ldots,v_7)=(6,2,5,1,4,0,3,7)$
(meaning the ordered list of labels). Its unit chords are exactly
all chords at path steps three and six. Consider the seven vectors
$(-1)^j(v_{j+1}-v_j)$ of length $D$, using the same letters for
the points. Their endpoint pairs are
$$
 (6,2),(5,2),(5,1),(4,1),(4,0),(3,0),(3,7).
$$
Each turn is strict in one sense, and their total is below $\pi$.
Indeed moving either end of an oriented chord one vertex backward
in convex order strictly rotates its direction backward. Appending
$(2,7),(2,6)$ completes exactly a half-turn: all intermediate
vectors lie strictly on the same angular side of the first because
their tails lie on the arc from $6$ back to $2$ and their heads
on the opposite arc (equivalently take signed heights over the
line through $6,2$). Each turn is below $\pi/3$ since its chord
between successive positions of the moving end is at most one.

For successive turn sizes $\alpha,\beta$ the squared three-step
length is
$$
 D^2-8D^2\sin(\alpha/2)\sin(\beta/2)\cos((\alpha+\beta)/2),
$$
by adding the three alternating vectors. The subtracted term
increases strictly in either variable ($\cos(\alpha+\beta/2)>0$
and symmetrically). Since all five three-step lengths equal one,
the six turns alternate $\lambda,\rho,\lambda,\rho,\lambda,\rho$.
The two six-step lengths are
$$
 2D\sin(\lambda/2)(1+2\cos(\lambda+\rho)),\quad
 2D\sin(\rho/2)(1+2\cos(\lambda+\rho)).
$$
This follows by grouping into three two-edge displacements, each
obtained from the preceding one by rotation through
$\lambda+\rho$. The factor is positive as $3(\lambda+\rho)<\pi$.
Both lengths equal one, so the turns all equal some $\tau$.

The original equal edge vectors thus rotate by the same angle
$\pi-\tau$ up to orientation and the path is inscribed in a
circle of radius $R=D/(2\cos(\tau/2))$. The three- and six-step
lengths give
$$
             2R\cos(3\tau/2)=1=2R\sin(3\tau).
$$
As $0<6\tau<\pi$, this forces $\tau=\pi/9$. A step is four
ninths of a turn. Hence the eight active sites are a regular
nonagon minus one vertex. The eleven other sites are diameter
isolates, so [2224](../regular-path-fourth-distance-rarity-2224/theorem.md)
contradicts the assumed counterexample. $\square$
