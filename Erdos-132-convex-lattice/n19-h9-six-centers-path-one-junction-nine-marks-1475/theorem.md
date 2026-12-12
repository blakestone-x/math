# Ten hull marks are impossible for the six-center path

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, take nine strict hull vertices H, six
second-length spoke centers C and ten other sites I. If the diameter
graph induced on C is a path P₆, **at most nine hull pairs are at
the second length**. This bound uses no occupied-junction count.
It is not a full exclusion of P₆.

Write D for the diameter and normalize the second length to one;
a unit hull pair is a mark. As in
[1465](../n19-h9-six-centers-one-vacancy-p6-all-spokes-excluded-1465/theorem.md),
the crossing census on C allows cyclic center labels 0,...,5
with precisely 02,03,13,14,25 at diameter distance. In fact only
the nine strict hull vertices with this diameter pattern are used
below.

## Hull census at ten or more marks

Choose the three noncenter positions out of the eight hull positions
after center 0; the centers go in the remaining positions in order.
Starting with the five prescribed diameters, try each subset of
additional diameter pairs incident with a noncenter, requiring all
disjoint diameters to cross. The recursion chooses additional edges
in increasing order, retaining the compatible tail and permitting
a stop at each node. For a disjoint noncrossing mark and diameter,
the strict diagonal sum requires both diagonals at D; for two
disjoint noncrossing marks at least one diagonal must be at D.
Try all sets of at least ten marks passing these necessary tests.

The script below checks 1,000 diameter assignments over all insertions
and finds only ten marked assignments, each with exactly ten marks.
After reflecting center indices by i↦3−i as needed, all have
```
             04=12=24=35=1.
```
Some noncenter W has W4=W5=1 and no diameter partner in C, so
its distances to **all** centers are at most one. In eight cases
15=1. In the other two there is also a noncenter T with
T4=D and T3=T5=1. W and T are necessarily distinct. Neither
case is assumed realizable.

## Common coordinates

Write P_i for center i, q=01 and p=D²−1. Take
P₀=(0,0), P₁=(q,0) with the centers counterclockwise.
Because P₂ and P₄ are on the same side of 01 with the distances
to its ends interchanged, they are reflections across x=q/2.
P₃ lies on that axis. The order of P₂,P₃,P₄ on the hull puts P₂
on the right of the axis (the ray 02 precedes 03). Since 24=1,
```
 P₂=((q+1)/2,v),    P₄=((q−1)/2,v),    P₃=(q/2,b).
```
Subtracting 12² from 02² gives p=q. In particular 0<q≤1; also
```
     v²=1−(1−q)²/4,          b²=1+q−q²/4,        b>v>0.
```

## Case 15 marked

P₅ is the reflection of P₄ across the perpendicular bisector of
12: the distances to P₁,P₂ are interchanged and both points are
on the same side of the line through those centers. Thus
```
 P₅=P₄−q(P₂−P₁)=((q²−1)/2,(1−q)v).
```
Indeed the change in projection onto the unit direction P₂−P₁
is 1−D²=−q. We claim q>1/2. Otherwise the absolute horizontal
difference of P₃,P₅ is (1+q−q²)/2≤5/8 and their vertical
difference is
```
 0 < b−(1−q)v ≤ sqrt(23)/4−sqrt(3)/4 < 77/100.
```
The squares of these bounds sum to less than one, contrary to
35=1.

Now use coordinates with P₁,P₂ at (−1/2,0),(1/2,0). By that same
reflection P₄,P₅ are at (q/2,h),(−q/2,h), where
h²=1+q−(1+q)²/4≥3/4 and h>0. W must be at
```
                 (0,h ± sqrt(1−q²/4)).
```
The upper choice is farther than one from P₁. The lower choice
is strictly inside the trapezoid 1245, since
h²−(1−q²/4)=(2q−1)/4>0. Thus W cannot be a strict hull vertex.

## Case with T

Return to the common coordinates. The reflection across x=q/2
sends P₅ to T. Indeed it produces distances D and one to P₄ and
P₃ respectively, on the right of the directed line from P₄ to P₃,
since P₅ is on the left of the line from P₂ to P₃. T is on the
required side: the disjoint diameters T4 and 03 must cross, so T
is on the open hull chain from 0 to 3, in particular not between
3 and 4. This determines the intersection uniquely.

Hence T and P₅ are symmetric with separation one, as are P₂ and
P₄. They are below line 24, since P₅ is on the hull chain from
4 to 2 opposite 3. P₅ is on the left of the symmetry axis:
in the strictly convex quadrilateral with top vertices P₂,P₄
and bottom pair T,P₅, P₂P₅ cannot be a side aligned vertically,
as the other bottom vertex would then be farther than D from P₂.
So the cyclic rectangle is 2,4,5,T. Its width is one and its
positive height r satisfies r²=D²−1=q≤1, since 25 is a diagonal.

With P₄,P₅ on its left side, the two unit-circle intersections
are on the horizontal midline at offsets ±sqrt(1−r²/4) from that
side. The left intersection is farther than one from P₂. The right
one is strictly inside the rectangle since 0<sqrt(1−r²/4)<1.
Neither is W. This finishes the proof.

## Replay and consequence

Use Python 3 with assertions enabled:
```sh
python3 -B masks.py | diff -u replay.txt -
```
The replay checks only the hull census. The two contradictions
above are analytic.

Combining the theorem with [1473](../n19-h9-six-centers-path-at-most-one-junction-1473/theorem.md), at most one junction is occupied.
The spoke count is ten minus the number of unsupported sites plus
the number of occupied junctions, hence at most eleven. It is at
least eleven since the unit length occurs on at least twenty pairs
and there are at most nine marks. Consequently **exactly one
junction is occupied, all ten sites of I are supported, and there
are exactly eleven spokes and nine marks**. These are necessary
conditions only.
