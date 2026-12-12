# Fourteen spokes at nine centers: one unsupported site is impossible

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132, suppose the nine strict hull vertices all have
second-length contacts to the other ten sites, and exactly fourteen
such contacts (spokes) occur. Normalize the second length to one;
write D for the diameter, p=D²−1, and m for the minimum. Let t be
the number of the ten other sites without a spoke. The remaining
possibilities are:

| t | Occupied junctions | Singles | Necessary conditions |
|---|---:|---:|---|
| 0 | 4 | 6 | p≤m²+sqrt(3)m and every pivot flank vacant |
| 2 | 6 | 2 | At least one pivot flank occupied, p>m²+sqrt(3)m |
| 3 | 7 | 0 | At least one pivot flank occupied, p>m²+sqrt(3)m |

In particular **t=1 is excluded**. This is a necessary reduction,
not an exclusion of any of the three listed rows. There is no
extra assumption that exactly six unit hull pairs occur.

## Setup and dependencies

Use the mark-independent geometry in
[1417](../n19-h9-four-second-pairs-six-centers-necessary-1417/theorem.md)
and [1426](../n19-h9-five-second-pairs-nine-center-fifteen-spokes-1426/theorem.md).
The strict hull H is cyclically labeled 0 through 8. The ten
other sites have pairwise distances below one, so at least six
unit hull pairs (marks) are needed for twenty unit pairs. All
seven lengths below one, in particular m, also have at least
twenty occurrences. The y=10−t supported sites Y lie on the nine
positive short arcs of the intersection of the unit disks about
H, in center order. There are j=14−y=4+t occupied junctions
(each with two consecutive supports) and 6−2t single sites
(each with one support), so 0≤t≤3.

In the diameter graph G every degree is one or two and disjoint
edges cross. A degree-two vertex, or pivot, has two consecutive
partners whose pair is its flank. Write X for the pivots with
occupied flank junction. We have D<1.18. At a pivot of flank
length h<1 the unique nearest point of the two partner disks'
intersection is at distance
```
       w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).
```
This follows by projection along the bisector toward the partners'
midpoint. If occupied the corresponding junction is this point.
As w increases strictly for h>0, X nonempty implies the strict gap
```
        m<w(1),     equivalently     p>m²+sqrt(3)m.             (1)
```

For t=2,3 with X empty use the **six retained junctions** test of
[1452](../n19-h9-six-or-more-marks-nine-centers-at-most-fourteen-spokes-1452/theorem.md):
retain any six occupied junctions. This uses no spoke count, only
the given hull and marks, six actual junctions, and the flanks
among the three omissions. For t=1 without (1), X is empty and
the **five retained junctions** test of 1452 applies. In particular
its short calls require the weak inequality m≥w(1), here explicit;
they do not need the other five off-hull sites to be supported.
Thus the two inherited incidence exclusions use 1,091 and 2,402
labels respectively. We do not invoke the fifteen-spoke conclusion
at fourteen spokes. It remains to exclude (1) for t=0,1.

## A path-end count under the strict gap

Assume (1), t≤1. Write k for the number of minimum pairs within H,
L for the number between H and Y, and r for the number of sides of
the polygon Y that are **not** minimum. The following are the local
rules in the minimum-path section of 1426 and the injectivity and
unsupported-degree results of
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md).

* A minimum pair within H must be the flank of an isolated
  three-vertex path of G (a hinge). Hence k≤3.
* The L mixed edges form a matching. Each leaf can use only a
  single on its diameter partner's arc. At a pivot the only
  possible supports are its two diameter partners. Thus a
  mixed edge using a junction is at a pivot in X and uses that
  pivot's own junction.
* Within Y only sides can be minimum. If t=1 its unsupported
  site has at most three minimum neighbors in H union Y.

Indeed all hull vertices are active and are centers, no diameter
is a side, D<1.2, and G has no triangles or four-cycles. A triangle
would leave an outside edge unable to cross all its edges, and
a four-cycle cannot have both disjoint pairs crossing. These check
the extra hypotheses of 1434. None of the quoted local rules
requires five or fewer singles.

Counting minimum pairs now gives
```
  20 ≤ k+L+y−r+3t,     L ≥ 10−2t+r−k,
  L ≤ min(9,6−2t+|X|),       k+|X| ≥ 4+r.                     (2)
```
For a mixed site W paired to i in H, choose **any** unit spoke
from i to a site Z in Y. If W and Z are connected along minimum
sides, their path together with iW must have at least d−1 edges
when 1/m>d−2. So W must have a site at least d−2 steps away on
its minimum-side component, or Z lies in a different component.
When r=0 the cycle has maximum step distance floor(y/2).
When r=1 the y-site path permits at most 2 max(0,y−d+2)
positions for W, counting from its two ends. These positions
must be distinct for all L mixed edges.

### Unless G consists of three isolated three-vertex paths

We have k≤1: two isolated three-vertex paths would leave three
nonisolated vertices, necessarily another such path. Also G has
four disjoint diameter edges inducing at most seven edges. To
see this, an even cycle is impossible: for any one edge AB, the
chain of cycle vertices other than A,B has an odd number of
edges, each crossing AB, so its endpoints are on opposite sides
of AB. Their edges to B and A then cannot cross. An odd cycle
precludes any outside edge, hence must be a nine-cycle, where
deleting one vertex gives a path on eight. For a union of paths
there is exactly one odd component unless all three are odd
paths of order three, since no vertex is isolated. Delete one
end of the odd path; the remaining even paths give the desired
matching. Thus the **sparse four** bound of 1426 gives m<.163,
allowing d=8.

By (2), L≥9−2t+r. For t=0 this forces r=0, impossible on the
ten-cycle since five steps are less than six. For t=1 the
nine-cycle likewise fails; a nine-site path allows at most
six positions but L≥8 there. Thus r≥2, forcing r=2, L=9, k=1.
There is an isolated three-vertex path, leaving six vertices
with at most four further pivots. By (2) all five possible
pivots must exist and belong to X. The occupied minimum hinge
gives m≤w(m), while every other pivot has longer flank and
therefore every supported site is farther than m from it.
This contradicts L=9.

### Three isolated three-vertex paths

There are just three flanks, so (2) implies at least one
minimum hinge is occupied. Thus m≤w(m). Also L≥7−2t+r
exceeds the number of singles. Some pivot uses a junction
at distance m, so strict increase of w and h≥m give
```
                       m=w(m).                                (3)
```
Every mixed pivot must therefore have a minimum hinge and
use its own junction, by uniqueness of the nearest point.

We may now use d=9 even before knowing all hinges are minimum.
Here are the details adapting the three-hinge argument of 1426.
Every path has a direction interval modulo π between its two
diameter lines, of width 2 asin(h/(2D))≥m/D. The short intervals
are disjoint: a diameter in any other component crosses both
arms, and its direction cannot be inside the interval since a
parallel through the pivot would separate the arms. The three
remaining gaps between components have width at least
δ=2 acos(1/D), by the vector-sum bound for disjoint diameters
with no joining diameter. Since a mixed minimum gives D≤1+m
by comparison with its diameter partner,
```
                π ≥ 3δ+3m/D ≥ 3δ+2(D−1)/D.
```
As in 1426, δ>1 at D=1.14, so D<1.14. Rationalizing (3) as in
that proof gives m≤(D−1)/sqrt(1−m²/4)<1.01(D−1)<.142
(using m<w(1)<.21). Thus 1/m>7. No upper bound on the other
flank lengths was needed beyond h<1.

The full cycle is impossible. At r=1 the path permits at most
six positions for t=0 and four for t=1, but L≥8−2t. Therefore
r≥2. Equality in k+|X|≥4+r now forces k=|X|=3, r=2 and
L=9−2t. All three pivots must use junctions, since at most
6−2t mixed edges can use singles. All three hinges have length
m. We finish with two small exact tests.

## Two mixed hinges from two base lengths

Collapse each consecutive leaf pair to a block. The three
pivot-to-block pairs must be pairwise crossing in the cyclic
order of the six objects, hence connect opposite objects.
Choosing one pivot from each opposite pair gives, up to
dihedral symmetry, either three consecutive pivots or alternating
pivots. Expanding the blocks gives exactly the following two
graphs. A mark and a disjoint noncrossing diameter require
both diagonals to be diameters, by strict diagonal-sum comparison
as in [1386](../n19-h9-four-second-pair-nine-center-reduction-1386/theorem.md).
Testing just this condition on each hull pair outside G leaves
only six possible marks in each case. All are therefore required.

| Case | Diameters | Marks | Word BPFQER | (O,T) |
|---|---|---|---|---|
| 0 | 03 04 15 16 27 28 | 02 05 14 17 26 38 | 014536 | (P,Q) |
| 1 | 04 05 16 26 37 38 | 03 06 15 27 36 48 | 015642 | (Q,P) |

Take the labeling clockwise. In the word BF=PQ=BE=OR=D and
BQ=PF=1. These are all the high hull pairs there. With a=BP,
b=FQ use the full-pair frame of
[1431](../n19-h9-five-second-pairs-nine-center-excluded-1431/theorem.md):
```
 B=(0,0), P=(a,0), F=((a+b)/2,−u), Q=((a−b)/2,−u),
 u=sqrt(1−(a−b)²/4),    p=ab.
```
Indeed F and Q are reflections across the bisector of BP,
being on the same side of BP with swapped distances to its
ends. From (3), p=m²+2m sqrt(1−m²/4), hence
```
           m = p / sqrt(2+p+sqrt(4+4p−p²)).
```
This is the smaller root in m² since m<.21.

For a diameter UV put v=V−U and J the counterclockwise
quarter-turn. Define
```
 A(U,V,σ) = V − m²v/(2D²) + σ (m/D) sqrt(1−m²/(4D²)) Jv.
```
This rotates V about U by the angle giving chord m, with
sign σ. Recover E=A(B,F,+1), R=A(O,T,−1). Indeed E immediately
precedes F, while R immediately follows T in both words. At
a strict hull vertex the rays to the others are clockwise in
their cyclic order and span less than π, fixing these signs.
The actual junctions at EF and TR are respectively
```
 Z(B,E,F), Z(O,T,R), where
 Z(U,V,W)=U+m((V+W)/2−U)/sqrt(D²−m²/4).
```
These are the nearest points by (3). Among the eight sites
use all squared distances except the six high hull pairs
and the four unit spokes to these two junctions. The eighteen
others and the explicit m² must fall in seven low levels.

## Exact replay

With Python 3 and GCC C++20, assertions enabled:
```sh
python3 marks.py > actual.txt
g++ -O3 -std=c++20 verify.cpp -o verify
./verify >> actual.txt
diff -u receipt.txt actual.txt
```
The only fresh searches are the two mark-candidate lists and
the two charts. The 1452 incidence tests and their dependencies
are inherited, not counted again.

Both a,b range over [1/128,1] by the rich factor-two bound:
consecutive lengths below or equal to one have ratio at most
two, as in 1431. Use closed simultaneous bisections through
depth fifteen. The clip p≤2/5 is valid since D<1.18. Arithmetic
is outward in units of 2^(−34), with signed 128-bit products
and square-root guesses corrected by integer comparisons.
Reject by bounds (including m as the minimum), eight strictly
ordered squared intervals, or a rank obstruction. For the
latter, propagate lower rank bounds from zero along disjoint
intervals: if 4^k times the smaller squared upper endpoint is
below the larger squared lower endpoint the gain is at least
k+1. Exceeding rank six, or failing to reach one by rank seven
even at maximal factor-two steps, is impossible.

Case 0 uses 1,369 terminal boxes and case 1 uses 904. None
remain open. This excludes (1) for t≤1 and proves the table.
