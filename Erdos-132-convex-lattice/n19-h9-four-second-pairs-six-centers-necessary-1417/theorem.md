# Four second-length hull pairs exclude nine centers

**Theorem.** A nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices and exactly four
second-length pairs among them cannot have all nine hull vertices
as spoke centers. Together with the
[eight-center exclusion](../n19-h9-four-second-pairs-eight-center-excluded-1414/theorem.md),
this gives at most seven centers under these hypotheses. We make
no exclusion of smaller center counts here.

## Occupancy

Normalize the second length to one. Call the four unit hull pairs
marks, and the unit pairs from the hull H to the ten remaining
sites spokes. D>1 is the diameter and m the minimum; all lengths
other than D occur on at least twenty pairs. There are seven low
lengths below one. Suppose every hull vertex has a spoke.

We use the [nine-center geometry](../n19-h9-four-second-pair-nine-center-reduction-1386/theorem.md).
Pairs off H are low, so the number s of spokes is at least sixteen.
The supported sites Y off H lie in strictly convex position on
the boundary of the intersection of the nine unit disks centered at
H. These disks give nine positive short arcs in cyclic center
order. A supported site is a single on an open arc, or is the
occupied junction of consecutive centers, with just those two
supports. With t unsupported sites and j occupied junctions we have
`s=10−t+j`, `j≤min(9,10−t)`. Excluding the
[fully supported sixteen-spoke case](../n19-h9-four-second-pair-nine-center-complete-1391/theorem.md)
leaves precisely the following numerical possibilities:
```
     t      s         j        singles
     0   17,18,19   7,8,9      3,2,1
     1   16,17,18   7,8,9      2,1,0
     2      16        8          0
```

The diameter graph G on H has degrees one or two; disjoint
diameters cross. Each degree-two vertex (pivot) has two consecutive
neighbors at distance below one. Their pair is its flank. Distinct
pivots have distinct flanks, since four diameters cannot form a
four-cycle. These conditions use nine centers, not a specified s.

## Seven retained junctions

Suppose no pivot has an occupied flank. In every remaining row
choose seven occupied junctions and ignore any others. All flanks
lie in the two omitted pairs. There are an odd number of pivots
by degree sum, so exactly one. The checker generates diameter
graphs in increasing edge order with the degree and crossing
conditions, keeping the first labeling under cyclic shifts and
reversal. Only `04 05 16 27 38` occurs here, with flank `45`.

For each of the eight choices of the additional omitted pair,
take every four-mark assignment satisfying the diagonal and fan
conditions of 1386: a disjoint noncrossing mark and diameter
require two diameter diagonals, two such marks require at least
one, and a marked neighbor cannot be intermediate in the radial
list of marks and diameters. There are seventy assignments per
choice. The following ledger uses the local certificates catalogued
in [1408](../n19-h9-four-second-pairs-eight-center-occupancy-1408/theorem.md),
not its eight-center conclusion. The checker tests exact diameter
and mark sets within each word, and an extra occupied junction
has its other center outside the word. Reversing cyclic order is
allowed. In each case B,P,F,Q occur in that order, BF=PQ=D,
BQ=1. The only additional high pairs in the word and the junction
requirements are as follows.

* **496 single:** ABPFQ with possible AF mark. Use AB,BP,FQ
  and the next junction from P or previous one into F.
* **46 joint:** BPFQAU with A,B,P,U consecutive, PF marked and
  at most one extra mark AF or UQ. Use AB,BP,PU and the junction
  preceding A or following U.
* **12 armQ:** BPFQX with X between P and F, BX=D and PF marked.
  Use BP,FQ and the junction following Q.
* **2 wing:** BPFQXR with X between P and F, BX=D, PF marked
  and possible RP mark. Use FQ,QR and the junction following R.
* **4 opposed:** ABPFQ with PF marked and possible AF mark.
  Use AB,BP,FQ and a continuation preceding A, following P,
  preceding F or following Q. Use the match-opposed certificate
  of [1399](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-75-labels-1399/theorem.md).
  Four disjoint diameters induce no further diameter on their
  eight endpoints (the checker verifies this). The smaller angle
  between any two of their lines is at least 2 acos(1/D), since
  the sum of suitably oriented vectors is a sum of two vectors
  of length at most one. Packing modulo π gives D²−1≤3−2√2<43/250,
  the required bound. No stronger diameter clip is assumed.

Those tests use the seven low lengths, not a count of supported
sites or a perimeter bound. In particular an ignored junction is
not treated as vacant in any test. This disposes of all 560 labels.

## At least one occupied flank

Write N(i) for the diameter neighbors of i, B for the pivot set,
and X for the nonempty set of pivots whose flank junction is
occupied. At a pivot with flank length h the minimum distance to
the intersection of the two partner disks is
```
             w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).
```
It is attained uniquely at the nearer circle intersection, by
bisector projection. For a pivot in X this point is the actual
junction: the other intersection is farther than one from the
pivot. As w is strictly increasing, the
[nine-center bounds](../n19-h9-three-second-pair-nine-center-one-unsupported-excluded-1369/theorem.md)
give
```
      m < w(1) < .21,       D²−1 > m²+sqrt(3)m,       D < 1.18.
```
The last bound uses only the diameter graph: four disjoint edges
or edges in three different components suffice as in 1369.

Recall the following minimum-pair rules of 1369, 1408 and 1414.
They are local under these inequalities.

1. A hull minimum joins the ends of an isolated three-vertex
   diameter path (a hinge). Each hull vertex has at most one
   minimum off H. If i has such a minimum in Y, each supporting
   center c must differ from i, satisfy ic>m, and belong to
   N(i) union N(v) for **every** v in N(i). In particular a
   degree-one vertex can use only a single, since its only two
   possible centers, when both exist, are a diameter apart.
   These centers lie in its component at graph distance at
   most two. A pivot in X can use only its own flank junction.
2. Hull vertices i,j sharing any off-hull minimum neighbor are
   not at D from each other, and every member of N(i) is at D
   from every member of N(j), by the shared-minimum lemma of
   1408. This applies to both supported and unsupported common
   neighbors, since it needs distances at most one to the
   partners. Call this the sharing test. In particular i,j cannot
   have a common diameter partner.
3. All minima within Y are sides of its polygon, since supporting
   normals at a minimum differ by at most D+m<sqrt(3).

### No unsupported sites

The occupied-flank argument of 1386 simplifies with at most
three singles. Indeed, if k is the number of hull minima, then
at most ten minima are within Y and at most nine join H to Y.
Thus k≥1, with at most k−1 hull vertices lacking a mixed minimum.
Since there is a separate three-vertex component, the remaining
components are paths: a diameter cycle would be odd and cannot
be crossed by an outside edge.

If k=1, both ends of the distinguished path require distinct
singles. The other six vertices need at least two more: each
component needs one, and if there is only one component its two
ends are five graph steps apart and cannot use a common supporting
center. If k≥2 the graph consists of three three-vertex paths.
Their six ends require separate singles whenever served, so at
most three ends and three pivots have mixed minima. Even adding
k≤3 and ten inner minima gives at most nineteen. This excludes t=0.

### The minimum ledger for one or two unsupported sites

Use the following sets of minimum pairs:
```
 M within H,        L from H to Y,        R within Y.
```
Each unsupported site has at most four minimum neighbors in H
and Y combined, and four require at least two hull neighbors, by
the angular lemma of 1408. Its proof uses only the selected
neighbor rays, the support bounds, and the diameter and minimum
inequalities above. Let b be the maximum number, capped at t,
of disjoint pairs passing the sharing test among hull vertices
outside X not used by L. Each unsupported site with four such
neighbors requires one such pair: vertices in X could attain a
mixed minimum only at their own junction, and a hull vertex has
at most one mixed minimum. Thus
```
         20 ≤ |M|+|L|+|R| + 3t + t(t−1)/2 + b.                     (1)
```

If a pivot in X has flank in M then m≤w(m). Every pivot
with a longer flank has disk distance strictly above m; a pivot
with flank length m can attain m only if w(m)=m and the unique
nearest point is occupied. So in this case only pivots in X
with flank in M need be considered for L.

A center P is regular if both ends of its arc are occupied and
it has no single on that arc. Its two junctions then form a
side of Y. The regular-side losses of 1369 and 1414 apply:

* If P has a diameter neighbor outside B, this side exceeds m
  by the endpoint margin bound.
* If P belongs to X and a diameter neighbor W in B has a minimum
  in L, this side also exceeds m. Indeed unless the first loss
  applies, a minimum side forces the angle between P's diameter
  rays below acos((D+1)/(2D)) by the short-turn bound of 1369.
  The two outer diameters of the three-edge path through P,W
  have line angle at least twice this threshold, so W's turn
  must be larger. Its flank is then longer, and its disk distance
  strictly exceeds the disk distance at P, which is at least m
  since P belongs to X. This contradicts W's minimum.

These tests use both endpoints of the regular arc and in the
second test also P's own occupied flank, not a bound on the total
number of gaps. Each charged regular arc removes a distinct side.

Finally a path of minimum edges between endpoints of a diameter
must have at least six edges; one between endpoints of a spoke
must have at least five. Indeed 1/m>4 and D/m>5: D/w(1)
decreases with D and at D=1.18 we have w(1)<.21.
We check only paths in M union L union R, which suffices for
a necessary test even when paths through unsupported sites exist.

## Exhaustion and the final three paths

For each diameter graph up to cyclic shifts and reversal choose
all actual gaps leaving X nonempty. Try all subsets M of hinges.
Try all multisets of single centers, placing multiple singles
on one arc in traversal order. Number Y from 9 in arc order,
singles before the outgoing junction of each center. Choose no
edge or one allowed edge per hull vertex for L, applying the
support, pivot, sharing and lost-side conditions. A branch can
stop if (1) fails even crediting every unprocessed hull vertex
having options, every uncharged side and b=t. Once L is fixed,
compute b and try every subset R of uncharged sides large enough
for (1). Breadth-first traversal tests the path lengths.

A row counts a graph and its gaps; a layout includes M and the
single positions; a path trial additionally specifies L,R.

| s | t | j | Rows | Layouts | Path trials | Passed |
|---|---|---|---:|---:|---:|---:|
| 16 | 1 | 7 | 460 | 51,120 | 280 | 1 |
| 17 | 1 | 8 | 116 | 2,574 | 0 | 0 |
| 18 | 1 | 9 | 13 | 32 | 0 | 0 |
| 16 | 2 | 8 | 116 | 286 | 2 | 0 |

The only survivor has diameters `03 04 15 16 27 28`, all three
hinges `34 56 78` at m, and all nine sides of Y at m. There
is a diameter (for instance 15) whose two endpoints both have
minimum neighbors in Y. Between the latter points the shorter
polygon path uses at most four sides, so **D≤6m**.

But its three diameter components give D≤2/√3 by the line
packing argument above, now with three directions. A pivot
with a mixed minimum and flank length m gives m≥w(m); we need
the reverse inequality as well, and have it because every
flank here has length m and X is nonempty. Rationalizing yields
```
       m/D ≤ w(m)/D ≤ (1−1/D)/sqrt(1−m²/4)
           < (1−.86)/.99 < 1/6,
```
using m<.21 and sqrt(D²−m²/4)≥D sqrt(1−m²/4).
This contradiction completes the exclusion.

Run Python 3.10+ with assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
python3 verify.py --ledger > ledger.txt
```
The optional output adds all 560 retained-junction assignments
in the order diameter edges, omitted pairs, marks, test, word,
continuation. Edge strings are read two digits at a time.
The cited local interval certificates are dependencies, not
rerun by the minimum ledger.
