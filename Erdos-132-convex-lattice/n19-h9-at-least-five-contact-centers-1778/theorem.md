# A monotone arc test forces five centers at nine hull vertices

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances and nine strict hull vertices,
at least **five** hull vertices have a contact with a nonvertex
at the second-largest distance.

The monotonicity below uses neither a nineteen-site hypothesis
nor a bound on the number of distances. The application uses
a finite hull census; there is no interval search here.

## Rays and a monotonicity rule

For a finite planar configuration normalize the second-largest
distance to one, with diameter D>1. A contact at a strict
hull vertex P is a site Y with PY=1. Its ray lies in the
closed inward angle at P, of width less than π. Thus comparisons
between such rays and other site rays are unambiguous.
Read the hull counterclockwise; “after” in an inward angle
means counterclockwise after, always by less than π.

**Ray rule.** For a diameter UV and a different strict hull
vertex P, each contact ray PY with Y not a diameter endpoint
lies strictly on the V side of PU. Indeed let a=PU and
b=PV. We have VY≤1, giving
```
    cos YPV ≥ b/2 > (a²+b²−D²)/(2ab) = cos UPV.
```
For the strict inequality a²+(1−a)b²<D², use either
a≤1 and b≤D, or a=D. Thus the ray is angularly closer
to PV than PU is and on the same side of PU as PV.
Consequently if the cyclic order is P,U,V then distances
to U strictly **increase** along distinct contacts at P
in increasing ray order; in order P,V,U they decrease.
This is just the strict cosine law on angles in [0,π).

**A second rule.** Let X be a nonvertex contact of a strict
vertex B. Let P be another strict vertex having a diameter
partner V in cyclic order B,P,V. Suppose a=PX<1 and
b=PB satisfies b²<1+a. For any nonvertex contact Y of P,
its distance from X increases strictly along the contacts
of P in increasing ray order.

Indeed BX is after BP by the first rule (apply at B with
diameter PV). Thus the triangle B,P,X is counterclockwise
and PB is after PX at P. As BY≤1 and BX=1,
```
         cos YPB ≥ b/2 > (a²+b²−1)/(2ab) = cos XPB
```
by b²<1+a. So PY is strictly after PX, proving the rule.
In both rules, when a sequence of such contact lists meets
at shared endpoints, strict monotonicity concatenates through
these endpoints if the direction agrees. A shared endpoint
is counted just once.

## Why four centers would give a single chain

Write H for the nine strict vertices, I for the ten others,
G for diameter pairs and M for marks (unit hull pairs).
The active sites A are the diameter endpoints. We have
|A|=8 or 9 by
[1721](../n19-h9-at-least-five-diameter-endpoints-1721/theorem.md),
[1730](../n19-h9-five-diameter-endpoints-excluded-1730/theorem.md),
[1719](../n19-h9-six-diameter-endpoints-excluded-1719/theorem.md)
and [1687](../n19-h9-seven-diameter-endpoints-excluded-1687/theorem.md).
Hence e=|M|≤7 by
[1733](../n19-h9-nine-endpoints-at-most-seven-marks-1733/theorem.md)
and [1756](../n19-h9-eight-endpoints-at-most-seven-marks-1756/theorem.md).
There are seven low lengths (below one), and at least twenty
unit pairs since the diameter is rare by the planar diameter bound.

Call the hull vertices with contacts in I centers C. All lie
in A by strict convexity of squared distance, and the contacts
are the only unit pairs outside M. At each nonvertex there
are at most two by [1030](../second-distance-local-degree2-1030/README.md).
Let j count double contacts in I and t count unsupported sites.
As in [1360](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md)
the intersection of the closed unit disks at C has positive
short arcs in center order, each double using a distinct
transition. Thus
```
                10−e+t ≤ j ≤ |C|.
```
Suppose |C|≤4. Then e=6 or 7.

Use the hull census described below. Delete the intermediate
partners from every diameter fan, retaining the reduced list B
of active vertices. Partners are read in hull order starting
after the pivot. We obtain |B|≥5. In every mask B induces
either a graph with two diameters inducing just those two
edges on their four ends, or a five-cycle. In the former
case summing oriented vectors at their smaller line angle
gives sqrt(2)D≤2 by the opposite sides. In the latter,
take a deleted leaf edge and the two disjoint edges avoiding
its partner in the cycle. Two of the three lines have smaller
angle at most 60 degrees, so sqrt(3)D≤D+1 by the same
sum since there is no diameter four-cycle. Hence D≤sqrt(2)
and D(D−1)<1 throughout.

Apply the disk insertion argument of
[1710](../n19-h9-six-diameter-endpoints-strict-gap-1710/theorem.md),
which uses this last inequality, not the minimum gap type.
Intermediate partners are leaves by crossing, and their
disks contain the reduced intersection strictly by the
positive-combination argument there. Each reduced vertex
has one or two reduced partners. Every reduced disk has
a positive arc: for disk Z its partner P violates just Z's
disk if it has no other reduced partner; otherwise move
P a fraction 1−1/D toward its other partner, as in 1710.
The common intersection contains I and has interior (ten
collinear points would need at least nine low lengths).
The arcs have the cyclic order of B, with just two supports
at each transition and every double occupying such a transition.
These local conclusions are also detailed in
[1737](../n19-h9-eight-endpoints-eight-marks-at-most-six-diameter-pairs-1737/theorem.md)
under the same insertion bound. They do not require a
contact in I on each reduced arc. For instance the outward
normal at a contact strictly minimizes its linear functional
among defining vertices at the corresponding disk center,
giving the cyclic order; a triple contact would preclude
a positive arc for the middle disk there.

Thus C is a proper subset of the cyclic list B; at most
|C|−1 successive pairs of B have both ends in C. We must
have |C|=4, e=7, j=3, t=0. In particular the four centers
are consecutive in B, and the three transitions of their
linear order are occupied. Every site of I lies on those
four arcs. With m the minimum, by
[1773](../n19-h9-seven-marks-full-support-forces-weak-gap-1773/theorem.md)
we have
```
        D²−1 ≤ m²+sqrt(3)m,      hence m>D−1.
```
A transition between two partners of a common pivot, at
separation f<1, is impossible: its nearer intersection lies
at distance
```
       sqrt(D²−f²/4)−sqrt(1−f²/4)
       < sqrt(D²−1/4)−sqrt(3)/2 ≤ m
```
from the pivot, and the other intersection is farther than
one. This also applies if the pivot has no contact in I.

Here are the exact steps in masks.py.

1. For the cyclic nonagon enumerate all diameter lists
   covering at least eight sites, requiring disjoint
   diameters to cross, then all sets of six or seven marks.
   For disjoint noncrossing pairs, a diameter and mark
   require two diameter diagonals, and two marks require
   at least one by strict diagonal sum. Keep the least G
   under dihedral permutations and the least M under its
   stabilizer. There are 2,324 and 676 rows respectively.
   Check the reduced-list size and graph properties above.
2. At e=7 take each four-term run in B. Reject a run with
   any of its three successive pairs an unmarked flank of
   a reduced pivot. Partner pairs cannot be diameters here:
   the reduced graph has maximum degree two on at least
   five nonisolated vertices, and a triangle would preclude
   any disjoint diameter by crossing. This leaves 1,015 rows.
3. Reject if adding one other hull vertex to C covers
   G and M. These five would cover all diameter and unit
   pairs, contrary to [1024](../n19-nine-core14-unrestricted-1024/README.md).
   Of 183 surviving choices, 100 have four diameter pairs and
   83 have five. In every one, |A|=8; in counterclockwise
   order starting at the first center the eight active
   sites are
```
         0 1 2 3 4 5 6 7,      C = {0,1,2,3},
         04, 15, 26, 37 are diameters.
```
An inactive hull vertex may intervene in this order. The
test imposes no absence of extra diameter pairs.

## The rank contradiction

List I as Y₁,…,Y₁₀ in boundary order, starting on the
0 arc and ending on the 3 arc. The shared endpoints
01,12,23 occur in order. On each closed arc the order
is increasing ray order; singletons in a contact list
cause no problem. There are at least **three singles**
on the 0 arc: on the concatenation of arcs 1,2,3
starting with the 01 junction, distances to 4 increase
strictly by the first rule with UV=40. These are low:
4 is not a center. Thus the concatenation has at most
seven sites. Reflection and the opposite diameter 73
give at least three singles on arc 3 as well.

Take X=Y₃. It is a single on arc 0 and flanked there
by Y₂ and Y₄ (possibly the first junction for Y₄).
For P=1,2,3 put a=PX<1 and b=P0. We verify b²<1+a,
automatic unless b=D. Each P has partner V=P+4 in
cyclic order 0,P,V. Hence all three initial single rays
from 0 are strictly after 0P, by the ray rule. Their
successive angular gaps are at least β=2 asin(m/2).
The angle from 0P to 0X therefore exceeds 2β and is
less than π. If b=D, this gives
```
     a² > (D−1)² + 4D m²(1−m²/4) > (D²−1)².
```
For the last step use m>D−1 and D+m²<2:
all ten supported sites are strict in their polygon of
diameter below one, so m<π/10<.315, and D≤sqrt(2).

By the second rule the distances to X increase strictly
through arcs 1,2,3. They already increase strictly along
the remainder of arc 0 by the chord formula. Thus the
seven distances XY₄,…,XY₁₀ are strictly increasing and
exhaust all low lengths. But XY₁₀ is smaller than the
larger of Y₂Y₁₀ and Y₄Y₁₀. Indeed the disk about Y₁₀
of that larger radius, below one, cuts a short arc on
the unit circle about 0. It contains both flanks, so
X in their open minor arc lies strictly inside. Both
flank distances are low, contradicting exhaustion.

For the sole finite check run Python 3.10+ with assertions:
```sh
python3 masks.py | diff -u replay.txt -
```

